From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kitty-themes: init at unstable-2022-01-01
Date: Mon, 07 Feb 2022 00:13:44 +0000
Message-ID: <153505.rc800254026@nixpkgs.nixlore.dev>
In-Reply-To: <153505.patch.aae194d8b236@nixpkgs.nixlore.dev>
References: <153505@nixpkgs.nixlore.dev> <153505.patch.aae194d8b236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153505#discussion_r800254026
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1104,6 +1104,8 @@ with pkgs;
>      inherit (darwin.apple_sdk.frameworks) Cocoa CoreGraphics Foundation IOKit Kernel OpenGL;
>    };
>  
> +  kitty-themes  = callPackage ../misc/kitty-themes  {};

```suggestion
  kitty-themes  = callPackage ../misc/kitty-themes {};
```
