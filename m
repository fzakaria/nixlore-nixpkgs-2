From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine{unstable,staging}: 7.2 -> 7.4,vkd3d: 1.2 -> 1.3
Date: Sun, 20 Mar 2022 17:39:26 +0000
Message-ID: <164621.rc830649602@nixpkgs.nixlore.dev>
In-Reply-To: <164621.patch.dd6c7096d629@nixpkgs.nixlore.dev>
References: <164621@nixpkgs.nixlore.dev> <164621.patch.dd6c7096d629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164621#discussion_r830649602
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/wine/vkd3d.nix b/pkgs/applications/emulators/wine/vkd3d.nix
> @@ -1,17 +1,17 @@
> [...]
>    src = fetchurl {
>      url = "https://dl.winehq.org/vkd3d/source/vkd3d-${version}.tar.xz";
> -    sha256 = "0szr1lw3xbgi9qjm13d1q4gyzzwv8i5wfxiwjg6dmwphrc7h6jxh";
> +    sha256 = "134b347806d34a4d2b39ea29ff1c2b38443793803a3adc50800855bb929fb8b2";
>    };
>  
> -  buildInputs = [ vulkan-headers spirv-headers ]
> +  buildInputs = [ vulkan-headers spirv-headers flex bison ]

```suggestion
  nativeBuildInputs = [ flex bison ]

  buildInputs = [ vulkan-headers spirv-headers ]
```
