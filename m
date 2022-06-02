From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libvgm & co: init
Date: Thu, 02 Jun 2022 20:43:16 +0000
Message-ID: <147503.rc888397363@nixpkgs.nixlore.dev>
In-Reply-To: <147503.rc888295458@nixpkgs.nixlore.dev>
References: <147503@nixpkgs.nixlore.dev> <147503.rc888295458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147503#discussion_r888397363
X-GitHub-Login: OPNA2608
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

~Done.~

Edit: Sent this on the wrong `*libvgm`, oops. Actually unnecessary on `vgmplay-libvgm` so I just removed it.
