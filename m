From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdr-plus: init at 2020-10-29
Date: Wed, 18 Nov 2020 00:39:17 +0000
Message-ID: <102922.rc525618850@nixpkgs.nixlore.dev>
In-Reply-To: <102922.patch.9d95646336ca@nixpkgs.nixlore.dev>
References: <102922@nixpkgs.nixlore.dev> <102922.patch.9d95646336ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102922#discussion_r525618850
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/hdr-plus/default.nix b/pkgs/applications/graphics/hdr-plus/default.nix
> @@ -0,0 +1,38 @@
> +{ stdenv, fetchFromGitHub
> +, cmake, halide
> +, libpng, libjpeg, libtiff, libraw
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "hdr-plus";

See #68518
```suggestion
  pname = "hdr-plus-unstable";
  version = "2020-10-29";
```
