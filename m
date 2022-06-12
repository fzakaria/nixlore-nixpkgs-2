From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pngpaste: init at 0.2.3
Date: Sun, 12 Jun 2022 01:47:55 +0000
Message-ID: <161288.rc895086988@nixpkgs.nixlore.dev>
In-Reply-To: <161288.patch.cbe518b29381@nixpkgs.nixlore.dev>
References: <161288@nixpkgs.nixlore.dev> <161288.patch.cbe518b29381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161288#discussion_r895086988
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9471,6 +9471,8 @@ with pkgs;
>      libpng = libpng12;
>    };
>  
> +  pngpaste = callPackage ../tools/graphics/pngpaste { };

```suggestion
  pngpaste = callPackage ../tools/graphics/pngpaste {
    inherit (darwin.apple_sdk.frameworks) AppKit Cocoa;
  };
```
