From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librealsense: enable build on aarch64-darwin and aarch64-linux
Date: Sun, 20 Jun 2021 20:05:55 +0000
Message-ID: <127547.rc654982598@nixpkgs.nixlore.dev>
In-Reply-To: <127547.patch.d27721b3f369@nixpkgs.nixlore.dev>
References: <127547@nixpkgs.nixlore.dev> <127547.patch.d27721b3f369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127547#discussion_r654982598
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/librealsense/default.nix b/pkgs/development/libraries/librealsense/default.nix
> @@ -1,6 +1,16 @@
> [...]
> +, cmake
> +, libusb1
> +, ninja
> +, pkg-config
> +, gcc
>  , cudaSupport ? config.cudaSupport or false, cudatoolkit
> -, enablePython ? false, pythonPackages ? null }:
> +, enablePython ? false, pythonPackages ? null

```suggestion
, enablePython ? false, pythonPackages
```
