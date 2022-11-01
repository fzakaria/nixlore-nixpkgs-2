From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] surrealdb: init at 1.0.0-beta.7
Date: Tue, 01 Nov 2022 11:37:24 +0000
Message-ID: <191443.rc1010336861@nixpkgs.nixlore.dev>
In-Reply-To: <191443.patch.6f2c9d4c9b04@nixpkgs.nixlore.dev>
References: <191443@nixpkgs.nixlore.dev> <191443.patch.6f2c9d4c9b04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191443#discussion_r1010336861
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/surrealdb/default.nix b/pkgs/servers/nosql/surrealdb/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  cargoHash = "sha256-VQlW78NNpJqKOCpOXBmNf37heftWXCIzMpYw+yQdGv4=";
> +
> +  LIBCLANG_PATH = "${llvmPackages.libclang.lib}/lib";
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +    llvmPackages.clang # needed for librocksdb-sys

Isn't this already fixed by LIBCOANG_PARH? Setting variables like that circumvent all *Inputs.
