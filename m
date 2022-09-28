From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreboot-configurator: init at 2022-08-22
Date: Wed, 28 Sep 2022 22:14:30 +0000
Message-ID: <193372.rc982904430@nixpkgs.nixlore.dev>
In-Reply-To: <193372.patch.ea6b6a46b6eb@nixpkgs.nixlore.dev>
References: <193372@nixpkgs.nixlore.dev> <193372.patch.ea6b6a46b6eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193372#discussion_r982904430
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/coreboot-configurator/default.nix b/pkgs/tools/misc/coreboot-configurator/default.nix
> @@ -0,0 +1,30 @@
> +{ lib, stdenv, fetchFromGitHub, inkscape, meson, ninja, pkg-config, libyamlcpp, nvramtool, qt5 }:
> +
> +stdenv.mkDerivation {
> +  pname = "coreboot-configurator";
> +  version = "2022-08-22";

```suggestion
  version = "unstable-2022-08-22";
```
