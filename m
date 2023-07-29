From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/modules/mk*Module: give resulting modules meaningful keys
Date: Sat, 29 Jul 2023 13:25:50 +0000
Message-ID: <245274.c1656730352@nixpkgs.nixlore.dev>
In-Reply-To: <245274@nixpkgs.nixlore.dev>
References: <245274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245274#issuecomment-1656730352
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added tests for the three types of modules (doRename, mkRemovedOptionModule and mkMergedOptionModule). Are we happy with the name format the `key`s get? If yes, I'd also document them.

I realise that there is the possibility of having the same `key` for different modules with how the `key`s are currently formed. We could make this less likely to happen on accident by using more unusual separators than `-`.
