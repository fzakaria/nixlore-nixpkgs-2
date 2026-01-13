From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Tue, 13 Jan 2026 14:58:33 +0000
Message-ID: <216245.rc2686798640@nixpkgs.nixlore.dev>
In-Reply-To: <216245.patch.7a3e9ef2a175@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev> <216245.patch.7a3e9ef2a175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#discussion_r2686798640
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/howdy/package.nix b/pkgs/by-name/ho/howdy/package.nix
> @@ -72,14 +74,22 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      hash = "sha256-OIN8A4q0zjtMOMzZgBqrKy2qOD8BDPB+euG6zerFbCE=";
> +    })
>  
> -    # Use os.execve instead of elevate package to preserve environment
> -    ./elevate.patch
> +    # # Fix python path for howdy-gtk. Uses python from meson option instead of
> +    # the system installation (which is not defined in this package).
> +    # # PR sent upstream https://github.com/boltgolt/howdy/pull/1049

Double `#`.
