From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xp-pen-deco-01-v2-driver: init at 3.2.3.220323-1
Date: Sat, 23 Jul 2022 07:54:00 +0000
Message-ID: <182218.rc928093466@nixpkgs.nixlore.dev>
In-Reply-To: <182218.r1048514105@nixpkgs.nixlore.dev>
References: <182218@nixpkgs.nixlore.dev> <182218.r1048514105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182218#discussion_r928093466
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/xp-pen-deco-01-v2-driver/default.nix b/pkgs/misc/drivers/xp-pen-deco-01-v2-driver/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  buildInputs = [
> +    libusb
> +    xorg.libX11
> +    xorg.libXtst
> +    xorg.libXi
> +    xorg.libXrandr
> +    xorg.libXinerama

The `xorg` scope gets exposed by `callPackage`:
```suggestion
    libX11
    libXtst
    libXi
    libXrandr
    libXinerama
```
