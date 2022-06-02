From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libvgm & co: init
Date: Thu, 02 Jun 2022 19:11:14 +0000
Message-ID: <147503.rc888298419@nixpkgs.nixlore.dev>
In-Reply-To: <147503.patch.65db75774bcb@nixpkgs.nixlore.dev>
References: <147503@nixpkgs.nixlore.dev> <147503.patch.65db75774bcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147503#discussion_r888298419
X-GitHub-Login: SuperSandro2000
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

This should be done in top-level.
