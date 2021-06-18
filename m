From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfce.thunar-media-tags-plugin: init at 0.3.0
Date: Fri, 18 Jun 2021 10:26:28 +0000
Message-ID: <127283.rc654321370@nixpkgs.nixlore.dev>
In-Reply-To: <127283.rc654313520@nixpkgs.nixlore.dev>
References: <127283@nixpkgs.nixlore.dev> <127283.rc654313520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127283#discussion_r654321370
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/xfce/thunar-plugins/media-tags/default.nix b/pkgs/desktops/xfce/thunar-plugins/media-tags/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  preConfigure = ''
> +    ./autogen.sh
> +  '';
> +
> +  meta = with lib; {
> +    description = "Thunar plugin providing tagging and renaming features for media files";
> +    maintainers = with maintainers; [ ncfavier ];

Those are set by `mkXfceDerivation`.
