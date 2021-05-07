From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/6]_vulkan:_1.2.162.0_=E2=86=92_1.2.176.0?=
Date: Fri, 07 May 2021 17:45:37 +0000
Message-ID: <122061.rc628399540@nixpkgs.nixlore.dev>
In-Reply-To: <122061.patch.ff77e35975b7@nixpkgs.nixlore.dev>
References: <122061@nixpkgs.nixlore.dev> <122061.patch.ff77e35975b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122061#discussion_r628399540
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/vulkan-tools-lunarg/default.nix b/pkgs/tools/graphics/vulkan-tools-lunarg/default.nix
> @@ -63,7 +82,6 @@ stdenv.mkDerivation rec {
>    '';
>  
>    # Same as vulkan-validation-layers
> -  libraryPath = lib.strings.makeLibraryPath [ vulkan-loader ];

@expipiplus1 I removed this because it didn't seem to be used anywhere.
