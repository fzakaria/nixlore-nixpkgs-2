From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-music-kontrollers: init
Date: Sat, 12 Mar 2022 00:11:50 +0000
Message-ID: <106822.rc825205989@nixpkgs.nixlore.dev>
In-Reply-To: <106822.patch.1282a971ebb7@nixpkgs.nixlore.dev>
References: <106822@nixpkgs.nixlore.dev> <106822.patch.1282a971ebb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106822#discussion_r825205989
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/open-music-kontrollers/synthpod.nix b/pkgs/applications/audio/open-music-kontrollers/synthpod.nix
> @@ -0,0 +1,13 @@
> +{ callPackage, lilv, libjack2, alsaLib, zita-alsa-pcmi, libxcb, xcbutilxrm, sratom, gtk2, gtk3, qt4, qt5,  libvterm-neovim, robodoc, cmake,... } @ args:

```suggestion
{ callPackage, lilv, libjack2, alsa-lib, zita-alsa-pcmi, libxcb, xcbutilxrm, sratom, gtk2, gtk3, qt4, qt5,  libvterm-neovim, robodoc, cmake,... } @ args:
```
