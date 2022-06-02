From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libvgm & co: init
Date: Thu, 02 Jun 2022 19:07:15 +0000
Message-ID: <147503.rc888295458@nixpkgs.nixlore.dev>
In-Reply-To: <147503.patch.1bab0eb399a7@nixpkgs.nixlore.dev>
References: <147503@nixpkgs.nixlore.dev> <147503.patch.1bab0eb399a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147503#discussion_r888295458
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -28694,6 +28705,12 @@ with pkgs;
>  
>    owamp = callPackage ../applications/networking/owamp { };
>  
> +  vgmplay-libvgm = callPackage ../applications/audio/vgmplay-libvgm {
> +    inherit (darwin) libiconv;

There is a toplevel libiconv which points to the correct version for linux and darwin. I think we should use that one instead.
