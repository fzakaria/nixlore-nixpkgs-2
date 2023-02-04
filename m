From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxigraph: init at 0.3.11
Date: Sat, 04 Feb 2023 16:22:48 +0000
Message-ID: <214014.rc1096555926@nixpkgs.nixlore.dev>
In-Reply-To: <214014.rc1095372915@nixpkgs.nixlore.dev>
References: <214014@nixpkgs.nixlore.dev> <214014.rc1095372915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214014#discussion_r1096555926
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/oxigraph/default.nix b/pkgs/servers/oxigraph/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  };
> +
> +  cargoSha256 = "sha256-Yqn6hwejg6LzcqW0MiUN3tqrOql6cpu/5plaOz+2/ns=";
> +
> +  nativeBuildInputs = [
> +    pkg-config llvmPackages.clang
> +  ];
> +  LIBCLANG_PATH = "${llvmPackages.libclang.lib}/lib";

Thanks!
