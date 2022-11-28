From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yabai: 4.0.4 -> 5.0.2
Date: Mon, 28 Nov 2022 23:54:02 +0000
Message-ID: <203504.rc1034167138@nixpkgs.nixlore.dev>
In-Reply-To: <203504.patch.27d6a8b410d9@nixpkgs.nixlore.dev>
References: <203504@nixpkgs.nixlore.dev> <203504.patch.27d6a8b410d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203504#discussion_r1034167138
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -37665,8 +37665,7 @@ with pkgs;
>    xzoom = callPackage ../tools/X11/xzoom {};
>  
>    yabai = darwin.apple_sdk_11_0.callPackage ../os-specific/darwin/yabai {
> -    inherit (darwin.apple_sdk.frameworks) Cocoa Carbon ScriptingBridge;
> -    inherit (darwin.apple_sdk_11_0.frameworks) SkyLight;

The syntax before was a bit sketchy. Don't mix SDK versions.
