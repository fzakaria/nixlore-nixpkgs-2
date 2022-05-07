From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwbuilder: add wayland support
Date: Sat, 07 May 2022 20:06:55 +0000
Message-ID: <171991.rc867390175@nixpkgs.nixlore.dev>
In-Reply-To: <171991.patch.470c724f83fa@nixpkgs.nixlore.dev>
References: <171991@nixpkgs.nixlore.dev> <171991.patch.470c724f83fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171991#discussion_r867390175
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/fwbuilder/default.nix b/pkgs/tools/security/fwbuilder/default.nix
> @@ -14,7 +25,8 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [
>      cmake
>      wrapQtAppsHook
> -  ];
> +  ]
> +  ++ optionals waylandSupport [ wayland wayland-protocols qtwayland ];

they should be in buildInputs
