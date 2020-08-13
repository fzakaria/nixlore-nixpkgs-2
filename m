From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] spacenav: init package and module
Date: Thu, 13 Aug 2020 19:42:05 +0000
Message-ID: <94234.rc470203675@nixpkgs.nixlore.dev>
In-Reply-To: <94234.patch.6e3ddd25b5c5@nixpkgs.nixlore.dev>
References: <94234@nixpkgs.nixlore.dev> <94234.patch.6e3ddd25b5c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94234#discussion_r470203675
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/3dconnexion-spacemouse-wireless.patch b/pkgs/applications/misc/blender/3dconnexion-spacemouse-wireless.patch
> @@ -0,0 +1,13 @@
> [...]
> +index dda78c0ac5b..be1c4c95185 100644
> +--- a/intern/ghost/intern/GHOST_NDOFManager.cpp
> ++++ b/intern/ghost/intern/GHOST_NDOFManager.cpp
> +@@ -239,7 +239,7 @@ bool GHOST_NDOFManager::setDevice(unsigned short vendor_id, unsigned short produ
> +     case 0x256F:  // 3Dconnexion
> +       switch (product_id) {
> +         case 0xC62E:  // plugged in
> +-        case 0xC62F:  // wireless

Is this somewhere upstream in blender, and could we `fetchpatch` from there?
