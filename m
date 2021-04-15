From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waybar: 0.9.5 -> 0.9.7
Date: Thu, 15 Apr 2021 20:45:02 +0000
Message-ID: <119561.rc614379446@nixpkgs.nixlore.dev>
In-Reply-To: <119561.patch.0fce3c1237c9@nixpkgs.nixlore.dev>
References: <119561@nixpkgs.nixlore.dev> <119561.patch.0fce3c1237c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119561#discussion_r614379446
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/waybar/default.nix b/pkgs/applications/misc/waybar/default.nix
> @@ -28,26 +28,15 @@
> [...]
>    };
>  
> -  patches = [
> -    # XXX: REMOVE ON NEXT VERSION BUMP
> -    # Fixes compatibility of the bluetooth and network modules with linux kernel
> -    # >=5.11
> -    # c.f. https://github.com/Alexays/Waybar/issues/994
> -    (fetchpatch {

Please remove fetchpatch from inputs.
