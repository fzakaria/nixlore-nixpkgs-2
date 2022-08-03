From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librealsense: add enableGUI switch
Date: Wed, 03 Aug 2022 22:31:16 +0000
Message-ID: <175048.rc937189365@nixpkgs.nixlore.dev>
In-Reply-To: <175048.patch.6a5f7b66ca60@nixpkgs.nixlore.dev>
References: <175048@nixpkgs.nixlore.dev> <175048.patch.6a5f7b66ca60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175048#discussion_r937189365
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/librealsense/default.nix b/pkgs/development/libraries/librealsense/default.nix
> @@ -32,7 +38,8 @@ stdenv.mkDerivation rec {
>      libusb1
>      gcc.cc.lib
>    ] ++ lib.optional cudaSupport cudaPackages.cudatoolkit
> -    ++ lib.optionals enablePython (with pythonPackages; [python pybind11 ]);
> +    ++ lib.optionals enablePython (with pythonPackages; [python pybind11 ])

```suggestion
    ++ lib.optionals enablePython (with pythonPackages; [ python pybind11 ])
```
