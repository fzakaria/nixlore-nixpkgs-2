From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.11] leveldb: reenable RTTI in build
Date: Sun, 02 Jan 2022 02:31:44 +0000
Message-ID: <153148.c1003653967@nixpkgs.nixlore.dev>
In-Reply-To: <153148@nixpkgs.nixlore.dev>
References: <153148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153148#issuecomment-1003653967
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, this isn't actually necessary, because 21.11 has leveldb 1.20, which apparently doesn't have the RTTI problem this fix is targeted at.

Closing.
