From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webp-pixbuf-loader: init at 0.0.3
Date: Sat, 01 Oct 2022 21:23:35 +0000
Message-ID: <152312.rc985146276@nixpkgs.nixlore.dev>
In-Reply-To: <152312.patch.6f0689ddca3b@nixpkgs.nixlore.dev>
References: <152312@nixpkgs.nixlore.dev> <152312.patch.6f0689ddca3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152312#discussion_r985146276
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/webp-pixbuf-loader/default.nix b/pkgs/development/libraries/webp-pixbuf-loader/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  # turning lib/gdk-pixbuf-#.#/#.#.#/loaders into lib/gdk-pixbuf-#.#/#.#.#/loaders.cache
> +  # removeSuffix is just in case moduleDir gets a trailing slash
> +  loadersPath = (lib.strings.removeSuffix "/" gdk-pixbuf.moduleDir) + ".cache";
> +in
> +stdenv.mkDerivation rec {
> +
> +  pname = "webp-pixbuf-loader";

```suggestion
  pname = "webp-pixbuf-loader";
```
