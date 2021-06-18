From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfce.thunar-media-tags-plugin: init at 0.3.0
Date: Fri, 18 Jun 2021 10:13:10 +0000
Message-ID: <127283.rc654313703@nixpkgs.nixlore.dev>
In-Reply-To: <127283.patch.5f555f58c189@nixpkgs.nixlore.dev>
References: <127283@nixpkgs.nixlore.dev> <127283.patch.5f555f58c189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127283#discussion_r654313703
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/xfce/thunar-plugins/media-tags/default.nix b/pkgs/desktops/xfce/thunar-plugins/media-tags/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    gtk3
> +    libxfce4util
> +    taglib
> +  ];
> +
> +  preConfigure = ''
> +    ./autogen.sh
> +  '';

This could be replaced with autoreconfHook.
