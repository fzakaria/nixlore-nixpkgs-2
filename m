From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-music-kontrollers: init
Date: Tue, 15 Mar 2022 00:49:14 +0000
Message-ID: <106822.rc826490445@nixpkgs.nixlore.dev>
In-Reply-To: <106822.rc826226615@nixpkgs.nixlore.dev>
References: <106822@nixpkgs.nixlore.dev> <106822.rc826226615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106822#discussion_r826490445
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

Why do you think the docs are out of date? I'm happy to ask upstream, but would like to understand  why I should be doubting them before I do.
What do you mean by "lists potentials"? Did you perhaps not see these are optional and are now wondering if they are, or did I misinterpret the question?
I know too little to understand why I shouldn't mix these. There are other nix pkgs that have multiple gui toolkits in their dependencies, no?
