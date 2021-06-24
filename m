From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: haskell/generic-builder: add benchmarkPhase
Date: Thu, 24 Jun 2021 12:03:00 +0000
Message-ID: <128012.rc657883965@nixpkgs.nixlore.dev>
In-Reply-To: <128012.patch.e4a08e825168@nixpkgs.nixlore.dev>
References: <128012@nixpkgs.nixlore.dev> <128012.patch.e4a08e825168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128012#discussion_r657883965
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -464,6 +466,12 @@ stdenv.mkDerivation ({
>      runHook postCheck
>    '';
>  
> +  benchmarkPhase = ''

The benchmarkPhase should probably check if `doBenchmark` is false.
