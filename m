From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/6]_vulkan:_1.2.162.0_=E2=86=92_1.2.176.0?=
Date: Sat, 24 Jul 2021 03:21:01 +0000
Message-ID: <122061.rc675939800@nixpkgs.nixlore.dev>
In-Reply-To: <122061.rc628399540@nixpkgs.nixlore.dev>
References: <122061@nixpkgs.nixlore.dev> <122061.rc628399540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122061#discussion_r675939800
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/vulkan-tools-lunarg/default.nix b/pkgs/tools/graphics/vulkan-tools-lunarg/default.nix
> @@ -63,7 +82,6 @@ stdenv.mkDerivation rec {
>    '';
>  
>    # Same as vulkan-validation-layers
> -  libraryPath = lib.strings.makeLibraryPath [ vulkan-loader ];

lgtm!
