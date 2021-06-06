From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] interception-tools: 0.2.1 -> 0.6.6
Date: Sun, 06 Jun 2021 15:16:59 +0000
Message-ID: <125910.rc646147087@nixpkgs.nixlore.dev>
In-Reply-To: <125910.patch.ceab4362b243@nixpkgs.nixlore.dev>
References: <125910@nixpkgs.nixlore.dev> <125910.patch.ceab4362b243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125910#discussion_r646147087
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/interception-tools/default.nix b/pkgs/tools/inputmethods/interception-tools/default.nix
> @@ -1,32 +1,29 @@
> -{ lib, stdenv, fetchurl, pkg-config, cmake, libyamlcpp,
> -  libevdev, udev }:
> +{ lib, stdenv, fetchFromGitlab, pkg-config, cmake, libyamlcpp,
> +  libevdev, udev, boost }:

```suggestion
{ lib, stdenv, fetchFromGitLab, pkg-config, cmake, libyamlcpp, libevdev, udev, boost }:
```
