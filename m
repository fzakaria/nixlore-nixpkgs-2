From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-desktop: add missing gsettings schemas on kaccess
Date: Mon, 14 Aug 2023 13:10:03 +0000
Message-ID: <243088.rc1293438496@nixpkgs.nixlore.dev>
In-Reply-To: <243088.patch.a37e23c8caef@nixpkgs.nixlore.dev>
References: <243088@nixpkgs.nixlore.dev> <243088.patch.a37e23c8caef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243088#discussion_r1293438496
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/plasma-desktop/default.nix b/pkgs/desktops/plasma-5/plasma-desktop/default.nix
> @@ -122,19 +129,16 @@ mkDerivation {
> [...]
>      ];
>    postInstall = ''
>      # Display ~/Desktop contents on the desktop by default.
>      sed -i "''${!outputBin}/share/plasma/shells/org.kde.plasma.desktop/contents/defaults" \
>          -e 's/Containment=org.kde.desktopcontainment/Containment=org.kde.plasma.folder/'
>    '';
> +
> +  # wrap kacces with wrapped gsettings so it can access accessibility schemas

And here
