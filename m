From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] duckdb: 0.9.0 -> 0.9.1
Date: Wed, 11 Oct 2023 13:11:16 +0000
Message-ID: <260423.rc1354987151@nixpkgs.nixlore.dev>
In-Reply-To: <260423.rc1354894960@nixpkgs.nixlore.dev>
References: <260423@nixpkgs.nixlore.dev> <260423.rc1354894960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260423#discussion_r1354987151
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/duckdb/default.nix b/pkgs/development/libraries/duckdb/default.nix
> @@ -37,6 +37,8 @@ stdenv.mkDerivation rec {
>  
>    cmakeFlags = [
>      "-DDUCKDB_EXTENSION_CONFIGS=${src}/.github/config/in_tree_extensions.cmake"
> +    "-DENABLE_EXTENSION_AUTOINSTALL=1"
> +    "-DENABLE_EXTENSION_AUTOLOADING=1"

Thanks for the explanation. It seems like there's consensus on disabling autoinstall/autoload.
