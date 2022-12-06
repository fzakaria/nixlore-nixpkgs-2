From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add `haskell.lib.incremental` utility
Date: Tue, 06 Dec 2022 16:14:58 +0000
Message-ID: <204020.rc1041177696@nixpkgs.nixlore.dev>
In-Reply-To: <204020.rc1041120023@nixpkgs.nixlore.dev>
References: <204020@nixpkgs.nixlore.dev> <204020.rc1041120023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204020#discussion_r1041177696
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -26,6 +26,7 @@ in
>  , doBenchmark ? false
>  , doHoogle ? true
>  , doHaddockQuickjump ? doHoogle && lib.versionAtLeast ghc.version "8.6"
> +, doInstallDist ? false

Yeah, I like `intermediate`.  Or maybe `intermediates` (as a contraction of `intermediateFiles`)
