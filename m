From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] blender: 2.93.5 -> 3.0.0, keep old as blender_2_93, refactor, support wayland
Date: Sat, 04 Dec 2021 05:30:50 +0000
Message-ID: <148550.rc762388616@nixpkgs.nixlore.dev>
In-Reply-To: <148550.patch.315e38ad37e7@nixpkgs.nixlore.dev>
References: <148550@nixpkgs.nixlore.dev> <148550.patch.315e38ad37e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148550#discussion_r762388616
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24220,6 +24220,10 @@ with pkgs;
>      inherit (darwin.apple_sdk.frameworks) Cocoa CoreGraphics ForceFeedback OpenAL OpenGL;
>    };
>  
> +  blender_2_9 = callPackage  ../applications/misc/blender/2.9.nix {

```suggestion
  blender_2_93 = callPackage  ../applications/misc/blender/2.93.nix {
```

or

```suggestion
  blender_2 = callPackage  ../applications/misc/blender/2.nix {
```
