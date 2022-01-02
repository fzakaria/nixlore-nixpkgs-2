From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leveldb: reenable RTTI in build
Date: Sun, 02 Jan 2022 02:32:52 +0000
Message-ID: <152283.c1003654030@nixpkgs.nixlore.dev>
In-Reply-To: <152283@nixpkgs.nixlore.dev>
References: <152283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152283#issuecomment-1003654030
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The predicted Ceph breakage on 21.11: [#149766 (comment)](https://github.com/NixOS/nixpkgs/pull/149766#issuecomment-1002840068)

I made PR #153148 for the backport but only after realised that this isn't necessary, because that breakage is only on `master`; 21.11 has `leveldb` 1.20, which doesn' have the problem yet.
