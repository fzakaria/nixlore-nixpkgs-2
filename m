From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gatotray: init at 3.3
Date: Mon, 22 Mar 2021 13:37:10 +0000
Message-ID: <117224.rc598720723@nixpkgs.nixlore.dev>
In-Reply-To: <117224.patch.3d565d39df75@nixpkgs.nixlore.dev>
References: <117224@nixpkgs.nixlore.dev> <117224.patch.3d565d39df75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117224#discussion_r598720723
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/gatotray/default.nix b/pkgs/tools/system/gatotray/default.nix
> @@ -0,0 +1,59 @@
> +{ stdenv, lib, pkgconfig, gdk_pixbuf, gtk2, fetchFromGitHub }:
> +
> +let version = "3.3"; in
> +stdenv.mkDerivation {
> +  pname = "gatotray";
> +  inherit version ;

```suggestion
stdenv.mkDerivation rec {
  pname = "gatotray";
  version = "3.3";
```
