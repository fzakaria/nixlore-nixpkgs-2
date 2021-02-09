From: "samuelrivas" <samuelrivas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.readline: fix Setup.hs to work with Cabal 3
Date: Tue, 09 Feb 2021 05:10:09 +0000
Message-ID: <111985.rc572598164@nixpkgs.nixlore.dev>
In-Reply-To: <111985.rc570816187@nixpkgs.nixlore.dev>
References: <111985@nixpkgs.nixlore.dev> <111985.rc570816187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111985#discussion_r572598164
X-GitHub-Login: samuelrivas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/patches/readline-fix-for-cabal-3.patch b/pkgs/development/haskell-modules/patches/readline-fix-for-cabal-3.patch
> @@ -0,0 +1,8 @@
> +--- a/Setup.hs	2021-02-04 14:01:09.557970245 +0100

So do you want me to close this issue until I have more time to figure out how to fix it without a patch? I don't think there is a problem upstream, maybe pinning the dependencies, but I am not sure. This started failing with a change in nixpkgs, I suspect that moving from Cabal 2 to Cabal 3, but I haven't verified it.
