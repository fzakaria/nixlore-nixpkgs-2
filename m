From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] houdini: improve packaging
Date: Wed, 06 Dec 2023 01:58:06 +0000
Message-ID: <256685.rc1416552093@nixpkgs.nixlore.dev>
In-Reply-To: <256685.patch.fb1261bce44e@nixpkgs.nixlore.dev>
References: <256685@nixpkgs.nixlore.dev> <256685.patch.fb1261bce44e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256685#discussion_r1416552093
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/houdini/runtime.nix b/pkgs/applications/misc/houdini/runtime.nix
> @@ -1,40 +1,13 @@
> [...]
> +{ lib, stdenv, requireFile, callPackage}:
>  
>  let
>    license_dir = "~/.config/houdini";
>  in
> -stdenv.mkDerivation rec {
> +callPackage ./runtime-build.nix rec {
>    version = "19.5.569";

```suggestion
  version = "19.5.569";
  eulaDate = "2021-10-13";
```
