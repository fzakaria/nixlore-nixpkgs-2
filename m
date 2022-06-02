From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libvgm & co: init
Date: Thu, 02 Jun 2022 20:46:47 +0000
Message-ID: <147503.rc888399827@nixpkgs.nixlore.dev>
In-Reply-To: <147503.rc888298419@nixpkgs.nixlore.dev>
References: <147503@nixpkgs.nixlore.dev> <147503.rc888298419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147503#discussion_r888399827
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mmlgui/default.nix b/pkgs/applications/audio/mmlgui/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +
> +let
> +  libvgmMegaDrive = libvgm.override {
> +    withAllEmulators = false;
> +    emulators = [
> +      "_PRESET_SMD"
> +    ];
> +  };

Moved it to `all-packages.nix`.
