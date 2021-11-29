From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.pop-shell: init
Date: Mon, 29 Nov 2021 23:08:20 +0000
Message-ID: <147542.rc758805341@nixpkgs.nixlore.dev>
In-Reply-To: <147542.patch.753c1f5a975b@nixpkgs.nixlore.dev>
References: <147542@nixpkgs.nixlore.dev> <147542.patch.753c1f5a975b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147542#discussion_r758805341
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/pop-shell/default.nix b/pkgs/desktops/gnome/extensions/pop-shell/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    extensionPortalSlug = "pop-shell";
> +  };
> +
> +  meta = with lib; {
> +    description = "Keyboard-driven layer for GNOME Shell";
> +    license = licenses.gpl3Only;
> +    platforms = platforms.linux;
> +    maintainers = [ ];

Please add yourself (or some other voluntary) as maintainer
