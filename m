From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.directories: init at 0.2
Date: Tue, 23 Feb 2021 08:42:40 +0000
Message-ID: <114038.rc580853544@nixpkgs.nixlore.dev>
In-Reply-To: <114038.patch.33e5a09cb6f1@nixpkgs.nixlore.dev>
References: <114038@nixpkgs.nixlore.dev> <114038.patch.33e5a09cb6f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114038#discussion_r580853544
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/directories/default.nix b/pkgs/development/ocaml-modules/directories/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    lib.optional (stdenv.hostPlatform.isWindows or stdenv.hostPlatform.isCygwin)
> +    ctypes;
> +
> +  meta = {
> +    homepage = "https://github.com/ocamlpro/directories";
> +    description =
> +      "An OCaml library that provides configuration, cache and data paths (and more!) following the suitable conventions on Linux, macOS and Windows";
> +    longDescription = ''

```suggestion
    description = "An OCaml library that provides configuration, cache and data paths (and more!) following the suitable conventions on Linux, macOS and Windows";
    longDescription = ''
```
