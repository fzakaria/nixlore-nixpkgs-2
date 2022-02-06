From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linthesia: init at 0.8.0
Date: Sun, 06 Feb 2022 16:04:25 +0000
Message-ID: <157455.rc800199874@nixpkgs.nixlore.dev>
In-Reply-To: <157455.patch.202f13c7b076@nixpkgs.nixlore.dev>
References: <157455@nixpkgs.nixlore.dev> <157455.patch.202f13c7b076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157455#discussion_r800199874
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/linthesia/default.nix b/pkgs/games/linthesia/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    SDL2_ttf
> +    SDL2_image
> +    gtk3.out # icon cache
> +  ];
> +
> +  meta = with lib; {
> +    description = "A game of playing music using a MIDI keyboard following a MIDI file";
> +    homepage = "http://linthesia.sourceforge.net";

Nit: is this homepage really a good choice?  By looking at it I'd think the SW has been abandoned for 10+ years.  I'd suggest `inherit (src.meta) homepage;` instead.
