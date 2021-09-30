From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] higan: 110 -> 115+unstable=2021-08-18
Date: Thu, 30 Sep 2021 15:01:18 +0000
Message-ID: <140043.rc719497800@nixpkgs.nixlore.dev>
In-Reply-To: <140043.patch.ad7eb5b4e60f@nixpkgs.nixlore.dev>
References: <140043@nixpkgs.nixlore.dev> <140043.patch.ad7eb5b4e60f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140043#discussion_r719497800
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -32571,7 +32571,7 @@ with pkgs;
>    };
>  
>    higan = callPackage ../misc/emulators/higan {
> -    inherit (gnome2) gtksourceview;
> +    
>      inherit (darwin.apple_sdk.frameworks) Carbon Cocoa OpenGL OpenAL;

```suggestion
    inherit (darwin.apple_sdk.frameworks) Carbon Cocoa OpenGL OpenAL;
```
