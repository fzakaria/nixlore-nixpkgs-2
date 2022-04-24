From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] kde/gear: 21.12.3 -> 22.04.0
Date: Sun, 24 Apr 2022 11:03:16 +0000
Message-ID: <169600.rc857108287@nixpkgs.nixlore.dev>
In-Reply-To: <169600.rc857057325@nixpkgs.nixlore.dev>
References: <169600@nixpkgs.nixlore.dev> <169600.rc857057325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169600#discussion_r857108287
X-GitHub-Login: andrevmatos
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

Done. Fixed-up and rebased in order to avoid polluting blame for these lines.
