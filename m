From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duckstation: unstable-2022-08-22 -> unstable-2022-07-08
Date: Fri, 07 Oct 2022 13:57:35 +0000
Message-ID: <194910.rc990121648@nixpkgs.nixlore.dev>
In-Reply-To: <194910.patch.c856e2c30601@nixpkgs.nixlore.dev>
References: <194910@nixpkgs.nixlore.dev> <194910.patch.c856e2c30601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194910#discussion_r990121648
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/duckstation/default.nix b/pkgs/applications/emulators/duckstation/default.nix
> @@ -44,55 +41,55 @@ stdenv.mkDerivation rec {
> [...]
>      runHook postInstall
>    '';
>  
>    doCheck = true;
>    checkPhase = ''
>      runHook preCheck
> -    bin/common-tests
> +    ./bin/common-tests

This is doing the exact same thing.
