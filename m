From: "ImExtends" <ImExtends@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Electron player: init at 2.0.8
Date: Wed, 26 Aug 2020 08:27:18 +0000
Message-ID: <96253.rc477125820@nixpkgs.nixlore.dev>
In-Reply-To: <96253.rc477061377@nixpkgs.nixlore.dev>
References: <96253@nixpkgs.nixlore.dev> <96253.rc477061377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96253#discussion_r477125820
X-GitHub-Login: ImExtends
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/electronplayer/electronplayer.nix b/pkgs/applications/video/electronplayer/electronplayer.nix
> @@ -0,0 +1,32 @@
> +{ appimageTools, stdenv, fetchurl }:
> +let
> +  pname = "electronplayer";
> +  version = "2.0.8";
> +  name = "${pname}-${version}";
> +
> +  src = fetchurl {
> +    url = "https://github.com/oscartbeaumont/ElectronPlayer/releases/download/v${version}-rc4/${name}.AppImage";

I'm not sure I completely understand, I should add a comment to remind the other maintainers / me to remove the -rc4 for the next releases, or do you want me to downgrade the version to 2.0.7 as the appimage was released with not additionals tags than 2.0.7 ?
