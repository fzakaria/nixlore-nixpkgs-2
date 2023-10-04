From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinygo: 0.26.0 -> 0.30.0
Date: Wed, 04 Oct 2023 07:23:40 +0000
Message-ID: <251527.c1746287265@nixpkgs.nixlore.dev>
In-Reply-To: <251527@nixpkgs.nixlore.dev>
References: <251527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251527#issuecomment-1746287265
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi all, I'm a maintainer of TinyGo :) I was working on updating the Nix package but then I discovered this PR.
> 
> Some review comments/questions inline.
> 
> One additional comment: avrgcc is no longer needed and can be removed. The avr-gcc and avr-libc dependencies have been removed a long time ago, and have been replaced by built-in equivalents (clang, picolibc).

@aykevl  welcome !

as you can already see your knowledge of TinyGo is very useful. In magical dreamland world all nix packages are written by package developers.

Please feel free to open your own PR ( if this makes collaboration easier, I don't really care which PR gets merged )

PS. i removed avrgcc
