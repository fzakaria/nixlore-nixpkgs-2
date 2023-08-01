From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codesign_allocate: use absolute path
Date: Tue, 01 Aug 2023 22:58:04 +0000
Message-ID: <238323.r1557945719@nixpkgs.nixlore.dev>
In-Reply-To: <238323@nixpkgs.nixlore.dev>
References: <238323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238323#pullrequestreview-1557945719
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Also LGTM. I dug into things a bit. I’m pretty sure `isFromNixpkgs` would be true at every stage, so adding `postLinkSignHook` to the assertions would be of limited value.

Reviewed-by: reckenrode <reckenrode@users.noreply.github.com>
