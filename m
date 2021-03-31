From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-shell-extension-pop-shell: init at 1.0.0
Date: Wed, 31 Mar 2021 19:34:45 +0000
Message-ID: <102150.rc605167444@nixpkgs.nixlore.dev>
In-Reply-To: <102150.patch.fcf0662807c9@nixpkgs.nixlore.dev>
References: <102150@nixpkgs.nixlore.dev> <102150.patch.fcf0662807c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102150#discussion_r605167444
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/pop-shell/default.nix b/pkgs/desktops/gnome-3/extensions/pop-shell/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    description = "A tiling extension for the GNOME Shell";
> +    longDescription = ''
> +      A keyboard-driven layer for GNOME Shell which allows for quick and
> +      sensible navigation and management of windows. The core feature of Pop
> +      Shell is the addition of advanced tiling window management.
> +    '';
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ ];

gpl3Only or gpl3Plus? Maintainer needs to be set.
