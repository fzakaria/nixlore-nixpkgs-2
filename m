From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.readline: fix Setup.hs to work with Cabal 3
Date: Tue, 09 Feb 2021 05:21:45 +0000
Message-ID: <111985.rc572601561@nixpkgs.nixlore.dev>
In-Reply-To: <111985.rc570816187@nixpkgs.nixlore.dev>
References: <111985@nixpkgs.nixlore.dev> <111985.rc570816187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111985#discussion_r572601561
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/patches/readline-fix-for-cabal-3.patch b/pkgs/development/haskell-modules/patches/readline-fix-for-cabal-3.patch
> @@ -0,0 +1,8 @@
> +--- a/Setup.hs	2021-02-04 14:01:09.557970245 +0100

>  I don't think there is a problem upstream

Hmm, I'm not sure what could be going on here then.  If this isn't a problem upstream, then it also shouldn't be a problem here in nixpkgs.

> This started failing with a change in nixpkgs, I suspect that moving from Cabal 2 to Cabal 3, but I haven't verified it.

If this is failing upstream when building with Cabal 3, then it is arguably a problem upstream.  I'd prefer that you send a proper fix upstream (or at least create an issue that the Nixpkgs maintainers can track), rather than just hacking around it here in nixpkgs.
