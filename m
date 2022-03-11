From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] funkin: init at 0.4.1
Date: Fri, 11 Mar 2022 17:03:00 +0000
Message-ID: <163583.rc824906937@nixpkgs.nixlore.dev>
In-Reply-To: <163583.patch.2478ff5e2810@nixpkgs.nixlore.dev>
References: <163583@nixpkgs.nixlore.dev> <163583.patch.2478ff5e2810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163583#discussion_r824906937
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/funkin/default.nix b/pkgs/games/funkin/default.nix
> @@ -0,0 +1,141 @@
> [...]
> +    ln -s $out/{lib/funkin,bin}/Funkin
> +
> +    # desktop file
> +    mkdir -p $out/share/applications
> +    ln -s ${desktopItem}/share/applications/* $out/share/applications
> +
> +    # icons
> +    mkdir -p $out/share/icons/hicolor/16x16/apps

maybe use a loop

https://grep.app/search?q=16%2032&regexp=true&filter[repo][0]=NixOS/nixpkgs&filter[lang][0]=Nix&filter[path][0]=pkgs/
