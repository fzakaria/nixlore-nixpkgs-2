From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.readline: fix Setup.hs to work with Cabal 3
Date: Tue, 09 Feb 2021 06:27:40 +0000
Message-ID: <111985.rc572624100@nixpkgs.nixlore.dev>
In-Reply-To: <111985.rc570816187@nixpkgs.nixlore.dev>
References: <111985@nixpkgs.nixlore.dev> <111985.rc570816187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111985#discussion_r572624100
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/patches/readline-fix-for-cabal-3.patch b/pkgs/development/haskell-modules/patches/readline-fix-for-cabal-3.patch
> @@ -0,0 +1,8 @@
> +--- a/Setup.hs	2021-02-04 14:01:09.557970245 +0100

Ah, that is a tricky situation!

The email address in the cabal file is libraries@haskell.org, so I guess you could try to contact that mailing list, but eh, that's quite annoying to do.

In this case, how about we just go ahead and merge this in like you have it, since it doesn't sound like there is a very good solution.
