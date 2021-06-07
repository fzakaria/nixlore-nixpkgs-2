From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Ghc 9.2
Date: Mon, 07 Jun 2021 17:55:37 +0000
Message-ID: <124999.c856143432@nixpkgs.nixlore.dev>
In-Reply-To: <124999@nixpkgs.nixlore.dev>
References: <124999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124999#issuecomment-856143432
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `haskell.packages.ghc8102Binary.ghc.withPackages` does not work.
> 
> * It seems to have extra symlinks to `libiconv.dylib` on darwin which break the build
> * Even if I fixed that problem, it didn't find any bundled packages or at least couldn't import them.
> 
> (Only tested on darwin so far).

That's sad.

Is there an solution for me to test darwin support? I can either:

- write a special case for darwing which restores the previous behavior
- try to debug in order to really understand the problem and fix darwin.
