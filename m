From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.dash-to-panel: fix wrongly shown version number and remove manual packaging (closes #157005)
Date: Fri, 18 Feb 2022 19:00:08 +0000
Message-ID: <157147.rc810267030@nixpkgs.nixlore.dev>
In-Reply-To: <157147.rc810210477@nixpkgs.nixlore.dev>
References: <157147@nixpkgs.nixlore.dev> <157147.rc810210477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157147#discussion_r810267030
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/dash-to-panel/default.nix b/pkgs/desktops/gnome/extensions/dash-to-panel/default.nix
> @@ -1,31 +0,0 @@
> [...]
> -    sha256 = "05bfd3b1g9zd86pl1rpgfqsmip271lasyfj8phpqf1gdds5yz6f6";
> -  };
> -
> -  buildInputs = [
> -    glib gettext
> -  ];
> -
> -  makeFlags = [ "INSTALLBASE=$(out)/share/gnome-shell/extensions" ];

Thank you for the info. I mistaken the gnome extension name from your PR #160726 🤦🏻‍♂️. Getting it directly from <https://extensions.gnome.org> fixes that issue.
