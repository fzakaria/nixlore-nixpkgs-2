From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] cinnamon: package and add default xapps, upgrade to latest
Date: Wed, 24 Nov 2021 15:39:43 +0000
Message-ID: <147080.rc756198376@nixpkgs.nixlore.dev>
In-Reply-To: <147080.patch.df84399f53cf@nixpkgs.nixlore.dev>
References: <147080@nixpkgs.nixlore.dev> <147080.patch.df84399f53cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147080#discussion_r756198376
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/pix/default.nix b/pkgs/desktops/cinnamon/pix/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +    librsvg
> +    json-glib
> +    clutter
> +  ];
> +
> +  meta = with lib; {
> +    description = "A generic image viewer from Linux Mint";
> +    homepage = "https://github.com/linuxmint/xviewer";

Wrong link?
