From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.wxPython_4_0: build on darwin
Date: Sun, 27 Dec 2020 01:32:22 +0000
Message-ID: <97101.rc549050964@nixpkgs.nixlore.dev>
In-Reply-To: <97101.patch.27830c70b1e2@nixpkgs.nixlore.dev>
References: <97101@nixpkgs.nixlore.dev> <97101.patch.27830c70b1e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97101#discussion_r549050964
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15758,7 +15758,7 @@ in
>    };
>  
>    wxmac = callPackage ../development/libraries/wxwidgets/3.0/mac.nix {
> -    inherit (darwin.apple_sdk.frameworks) AGL Cocoa Kernel;
> +    inherit (darwin.apple_sdk.frameworks) AGL Cocoa WebKit Kernel;

```suggestion
    inherit (darwin.apple_sdk.frameworks) AGL Cocoa Kernel WebKit;
```
