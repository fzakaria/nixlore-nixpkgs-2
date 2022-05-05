From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CrystFEL: init at 0.10.1
Date: Thu, 05 May 2022 23:01:38 +0000
Message-ID: <147486.rc866373456@nixpkgs.nixlore.dev>
In-Reply-To: <147486.patch.93332c27798a@nixpkgs.nixlore.dev>
References: <147486@nixpkgs.nixlore.dev> <147486.patch.93332c27798a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147486#discussion_r866373456
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/physics/crystfel/default.nix b/pkgs/applications/science/physics/crystfel/default.nix
> @@ -125,22 +107,44 @@ let
> [...]
>    version = "0.10.1";
>    src = fetchurl {
>      url = "https://www.desy.de/~twhite/${pname}/${pname}-${version}.tar.gz";
>      sha256 = "0i9d5ggalic7alj97dxjdys7010kxhm2cb4lwakvigl023j8ms79";
>    };
> -  nativeBuildInputs = [ meson pkg-config ninja flex bison doxygen opencl-headers ] ++ lib.optionals withGui [ wrapGAppsHook ];
> +  nativeBuildInputs =
> +    [ meson pkg-config ninja flex bison doxygen opencl-headers ]

```suggestion
  nativeBuildInputs = [ meson pkg-config ninja flex bison doxygen opencl-headers ]
```
