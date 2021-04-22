From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] displaylink: 5.3.1 -> 5.4.0 (+evdi)
Date: Thu, 22 Apr 2021 09:08:22 +0000
Message-ID: <119664.rc618222096@nixpkgs.nixlore.dev>
In-Reply-To: <119664.patch.2bc26039f346@nixpkgs.nixlore.dev>
References: <119664@nixpkgs.nixlore.dev> <119664.patch.2bc26039f346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119664#discussion_r618222096
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/displaylink/default.nix b/pkgs/os-specific/linux/displaylink/default.nix
> @@ -20,17 +20,17 @@ let
> [...]
> +    sha256 = "1m2l3bnlfwfp94w7khr05npsbysg9mcyi7hi85n78xkd0xdcxml8";
>      message = ''
>        In order to install the DisplayLink drivers, you must first
>        comply with DisplayLink's EULA and download the binaries and
>        sources from here:
>  
> -      https://www.displaylink.com/downloads/file?id=1576
> +      https://www.synaptics.com/node/3751

```suggestion
      https://www.synaptics.com/products/displaylink-graphics/downloads/ubuntu-5.4
```
