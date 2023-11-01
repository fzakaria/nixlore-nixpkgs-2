From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passim: init unstable-2023-07-31
Date: Wed, 01 Nov 2023 12:51:19 +0000
Message-ID: <247616.rc1378759993@nixpkgs.nixlore.dev>
In-Reply-To: <247616.patch.b19939438688@nixpkgs.nixlore.dev>
References: <247616@nixpkgs.nixlore.dev> <247616.patch.b19939438688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247616#discussion_r1378759993
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/passim/default.nix b/pkgs/servers/passim/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    rev = "ea75eee265cf6694c98e75b7e2ae2e3cd8f413ae";
> +    hash = "sha256-pHH/nVFTQiK14loLcoCmh8iOkFh4KU5i+9ZEutoCpCA=";
> +  };
> +  nativeBuildInputs = [ meson ninja pkg-config python3 ];
> +  buildInputs = [ glib gobject-introspection systemd ];
> +  mesonFlags = [ "-Dsystemd_root_prefix=$out" ];
> +  meta = finalAttrs.src.meta // {
> +    description = "A local caching server";

```suggestion
    description = "Local caching server for HTTP resources";
```
