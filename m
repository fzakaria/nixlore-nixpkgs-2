From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OCaml 4.12.0-beta1 -> 4.12.0
Date: Wed, 24 Feb 2021 20:14:12 +0000
Message-ID: <114261.rc582270876@nixpkgs.nixlore.dev>
In-Reply-To: <114261.patch.54b6e6d35879@nixpkgs.nixlore.dev>
References: <114261@nixpkgs.nixlore.dev> <114261.patch.54b6e6d35879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114261#discussion_r582270876
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ocaml/4.12.nix b/pkgs/development/compilers/ocaml/4.12.nix
> @@ -1,7 +1,7 @@
>  import ./generic.nix {
>    major_version = "4";
>    minor_version = "12";
> -  patch_version = "0-beta1";
> +  patch_version = "0";
>    src = fetchTarball {

Please remove the `src` attribute and add a `sha256` attribute.
