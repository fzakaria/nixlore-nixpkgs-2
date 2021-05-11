From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11_legacy304: remove
Date: Tue, 11 May 2021 06:43:38 +0000
Message-ID: <122540.rc629887959@nixpkgs.nixlore.dev>
In-Reply-To: <122540.patch.0f0660d8ef5d@nixpkgs.nixlore.dev>
References: <122540@nixpkgs.nixlore.dev> <122540.patch.0f0660d8ef5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122540#discussion_r629887959
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
> @@ -73,32 +64,4 @@ rec {
> [...]
> -    persistencedSha256 = null;
> -    useGLVND = false;
> -    useProfiles = false;
> -    settings32Bit = true;
> -
> -    prePatch = let
> -      debPatches = fetchurl {
> -        url = "mirror://debian/pool/non-free/n/nvidia-graphics-drivers-legacy-304xx/"

This url also no longer exists.
