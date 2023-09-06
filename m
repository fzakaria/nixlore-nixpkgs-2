From: "dlip" <dlip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turbo: 1.10.7 -> 1.10.13
Date: Wed, 06 Sep 2023 00:18:46 +0000
Message-ID: <253339.rc1316544746@nixpkgs.nixlore.dev>
In-Reply-To: <253339.rc1316247815@nixpkgs.nixlore.dev>
References: <253339@nixpkgs.nixlore.dev> <253339.rc1316247815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253339#discussion_r1316544746
X-GitHub-Login: dlip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/turbo/default.nix b/pkgs/tools/misc/turbo/default.nix
> @@ -24,20 +24,22 @@
> [...]
>    ffi = rustPlatform.buildRustPackage {
>      pname = "turbo-ffi";
>      inherit src version;
>      cargoBuildFlags = [ "--package" "turborepo-ffi" ];
>  
> -    cargoHash = "sha256-j+r1irE0OGMfr9TAYhTOsFjBNzxjmF5/e7EebtshuG8=";
> +    cargoLock = {
> +      lockFile = "${src}/Cargo.lock";

Cheers updated
