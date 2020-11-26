From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openzone: init at 1.2.9
Date: Thu, 26 Nov 2020 01:08:52 +0000
Message-ID: <93917.rc530717365@nixpkgs.nixlore.dev>
In-Reply-To: <93917.patch.50e0de123279@nixpkgs.nixlore.dev>
References: <93917@nixpkgs.nixlore.dev> <93917.patch.50e0de123279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93917#discussion_r530717365
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/icon-slicer/default.nix b/pkgs/tools/X11/icon-slicer/default.nix
> @@ -0,0 +1,30 @@
> +{ stdenv, fetchurl, pkg-config, gdk-pixbuf, popt }:
> +stdenv.mkDerivation rec {
> +  pname = "icon-slicer";
> +  version = "0.3";
> +
> +  src = fetchurl {
> +    url =
> +      "https://freedesktop.org/software/icon-slicer/releases/icon-slicer-${version}.tar.gz";

```suggestion
    url = "https://freedesktop.org/software/icon-slicer/releases/icon-slicer-${version}.tar.gz";
```
