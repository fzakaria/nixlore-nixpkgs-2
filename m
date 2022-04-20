From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: migrate to -fno-common
Date: Wed, 20 Apr 2022 02:55:06 +0000
Message-ID: <110571.c1103418667@nixpkgs.nixlore.dev>
In-Reply-To: <110571@nixpkgs.nixlore.dev>
References: <110571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110571#issuecomment-1103418667
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, nothing in this PR really moved in the last 14 months. The progress looks pretty stale to me.

Progress does seem stale, and I don't intend to apply pressure. I think the change is important enough to keep the ticket open as a tracking issue, even if we don't expect any changes in the near future. 

> Yikes, sorry - not sure I have the time to pick this up at the moment. Not sure what the best way forward is - this seems worth doing, but it's not exactly a huge priority.

Thank you for your hard work on this! I'm just keeping the stale bot away.

> From what I understand `clang-11+` does default to `-fno-common` in fresh versions as well and `nixpkgs` does not change the default. I usually use it as an immediate justification for `-fno-common` fixes in `nixpkgs` ( https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+fix+fno-common+toolchain ).

For clang 11 exactly, the compiler used for darwin platforms, nixpkgs does change the default. I added this as part of #105026 hoping it'd be temporary.

https://github.com/NixOS/nixpkgs/blob/62745b65f4684a4772bd70fdfa09669a9c6af874/pkgs/development/compilers/llvm/11/clang/default.nix#L53-L64
