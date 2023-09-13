From: "anka-213" <anka-213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross compiling to x86_64-darwin from aarch64-darwin seems broken
Date: Wed, 13 Sep 2023 16:22:56 +0000
Message-ID: <180771.c1717945718@nixpkgs.nixlore.dev>
In-Reply-To: <180771@nixpkgs.nixlore.dev>
References: <180771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180771#issuecomment-1717945718
X-GitHub-Login: anka-213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running into this issue when trying to use static builds on `x86_64-darwin` using `pkgsStatic`. It's technically not cross-compilation as far as I could tell, so I wonder if it would be possible to just use `Libsystem` directly instead of `LibsystemCross`, but when I try that I get infinite recursion in nix which I have no clue how to debug.
