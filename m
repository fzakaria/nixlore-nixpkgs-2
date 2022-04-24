From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] kde/gear: 21.12.3 -> 22.04.0
Date: Sun, 24 Apr 2022 02:47:14 +0000
Message-ID: <169600.rc857057325@nixpkgs.nixlore.dev>
In-Reply-To: <169600.patch.69b03815604f@nixpkgs.nixlore.dev>
References: <169600@nixpkgs.nixlore.dev> <169600.patch.69b03815604f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169600#discussion_r857057325
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/falkon.nix b/pkgs/applications/kde/falkon.nix
> @@ -27,21 +19,14 @@ mkDerivation rec {
> [...]
> -    cmake
> -    extra-cmake-modules
> -    pkg-config
> -    qmake
> -    qttools
> -    wrapQtAppsHook
> -  ];
> +  nativeBuildInputs = [ cmake extra-cmake-modules pkg-config qttools wrapQtAppsHook ];

Nitpick: I think you should keep it as separate lines since changing the format makes it harder to see what you changed. Keeping it as separate lines or keeping it as a single line (if it was already like that) makes the diff easy to read on github.
