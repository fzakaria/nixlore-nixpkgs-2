From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Budgie Desktop
Date: Fri, 17 Feb 2023 16:11:41 +0000
Message-ID: <216737.rc1110027545@nixpkgs.nixlore.dev>
In-Reply-To: <216737.patch.1c9ad3ec47cd@nixpkgs.nixlore.dev>
References: <216737@nixpkgs.nixlore.dev> <216737.patch.1c9ad3ec47cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216737#discussion_r1110027545
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/budgie/budgie-control-center/default.nix b/pkgs/desktops/budgie/budgie-control-center/default.nix
> @@ -0,0 +1,127 @@
> [...]
> +    upower
> +  ];
> +
> +  preConfigure = ''
> +    # For ITS rules
> +    addToSearchPath "XDG_DATA_DIRS" "${polkit.out}/share"
> +  '';
> +

Switching sound effects doesn't work because the audio files are somewhere else. Check `gnome-control-center`.
