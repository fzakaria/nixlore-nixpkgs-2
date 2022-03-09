From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ffmpeg: init at 1.0.1
Date: Wed, 09 Mar 2022 08:13:27 +0000
Message-ID: <163224.rc822385027@nixpkgs.nixlore.dev>
In-Reply-To: <163224.patch.36f350ed5705@nixpkgs.nixlore.dev>
References: <163224@nixpkgs.nixlore.dev> <163224.patch.36f350ed5705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163224#discussion_r822385027
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ffmpeg/ffmpeg-avutil.nix b/pkgs/development/ocaml-modules/ffmpeg/ffmpeg-avutil.nix
> @@ -0,0 +1,21 @@
> +{ lib, buildDunePackage, dune-configurator, pkg-config, fetchFromGitHub, callPackage
> +, ffmpeg-base ? callPackage ./base.nix { }
> +, ffmpeg
> +}:
> +
> +buildDunePackage {
> +  pname = "ffmpeg-avutil";

```suggestion
  pname = "ffmpeg-avutil";
  minimalOCamlVersion = "4.08";
```
