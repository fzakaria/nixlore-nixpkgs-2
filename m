From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-music-kontrollers: init
Date: Mon, 14 Mar 2022 20:29:44 +0000
Message-ID: <106822.rc826351170@nixpkgs.nixlore.dev>
In-Reply-To: <106822.rc826226615@nixpkgs.nixlore.dev>
References: <106822@nixpkgs.nixlore.dev> <106822.rc826226615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106822#discussion_r826351170
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/open-music-kontrollers/synthpod.nix b/pkgs/applications/audio/open-music-kontrollers/synthpod.nix
> @@ -0,0 +1,13 @@
> [...]
> +callPackage ./generic.nix (args // rec {
> +  pname = "synthpod";
> +  version = "unstable-2021-10-22";
> +
> +  url = "https://git.open-music-kontrollers.ch/lv2/synthpod/snapshot/synthpod-6f284bdad882037a522c120af92b96d8abf2de60.tar.xz";
> +  sha256 = "sha256-59WBlOKum5Pcmq2CfFfRHCNEa8uPCoBk0kSjFlIcypw=";
> +
> +  additionalBuildInputs = [ lilv libjack2 alsa-lib zita-alsa-pcmi libxcb xcbutilxrm sratom gtk2 gtk3 qt4 qt5.qtbase qt5.wrapQtAppsHook  libvterm-neovim robodoc cmake ];

Yup: https://github.com/OpenMusicKontrollers/synthpod#optional-dependencies-for-plugin-uis
