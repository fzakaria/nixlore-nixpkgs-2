From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mouse-m908: init at 3.3
Date: Sat, 01 Jul 2023 14:25:10 +0000
Message-ID: <197661.rc1248860296@nixpkgs.nixlore.dev>
In-Reply-To: <197661.patch.1c0c971b25ea@nixpkgs.nixlore.dev>
References: <197661@nixpkgs.nixlore.dev> <197661.patch.1c0c971b25ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197661#discussion_r1248860296
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mouse-m908/default.nix b/pkgs/tools/misc/mouse-m908/default.nix
> @@ -0,0 +1,25 @@
> +{ lib, stdenv, fetchFromGitHub, libusb1, cmake, udev, pkg-config }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "mouse-m908";
> +  version = "3.3";
> +  tag = "v${version}";

```suggestion
```
you can delete this and just do it below.
