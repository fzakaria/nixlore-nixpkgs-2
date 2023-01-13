From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qdmr: init at 0.11.2, added janik as maintainer
Date: Fri, 13 Jan 2023 16:41:31 +0000
Message-ID: <209733.rc1069677038@nixpkgs.nixlore.dev>
In-Reply-To: <209733.rc1069666114@nixpkgs.nixlore.dev>
References: <209733@nixpkgs.nixlore.dev> <209733.rc1069666114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209733#discussion_r1069677038
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/qdmr/default.nix b/pkgs/applications/radio/qdmr/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    cmake
> +    wrapQtAppsHook
> +  ];
> +
> +  buildInputs = [
> +    libyamlcpp
> +    libusb1
> +    libsForQt5.qt5.qtlocation

It will only build if i remove libsForQt5.qt5 but dosn't that stop ensuring that it ueses qt5 libs instead of some other version, or is there some nixos magick going on making it know it hase to use qt5?
