From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-obfuscate: 0.0.7 -> 0.0.9
Date: Thu, 04 May 2023 20:53:53 +0000
Message-ID: <229565.rc1185502930@nixpkgs.nixlore.dev>
In-Reply-To: <229565.patch.52fdb8a669b3@nixpkgs.nixlore.dev>
References: <229565@nixpkgs.nixlore.dev> <229565.patch.52fdb8a669b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229565#discussion_r1185502930
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gnome-obfuscate/default.nix b/pkgs/applications/graphics/gnome-obfuscate/default.nix
> @@ -1,73 +1,67 @@
> [...]
>  , gettext
>  , meson
>  , ninja
>  , pkg-config
> -, python3
>  , rustPlatform
>  , wrapGAppsHook4
> -

Could you leave the empty lines? I sometimes use them to separate buildinputs/nativebuildinputs/other
