From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qdmr: init at 0.11.2, added janik as maintainer
Date: Fri, 13 Jan 2023 16:45:07 +0000
Message-ID: <209733.rc1069680773@nixpkgs.nixlore.dev>
In-Reply-To: <209733.rc1069666114@nixpkgs.nixlore.dev>
References: <209733@nixpkgs.nixlore.dev> <209733.rc1069666114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209733#discussion_r1069680773
X-GitHub-Login: ajs124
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

There's only a qt5 version of `qtlocation`. Maybe also qt6, you'd get that if you were using `qt6Packages.callPackage` instead of `libsForQt5.callPackage`.
