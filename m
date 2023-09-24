From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postman: add openssl dependency
Date: Sun, 24 Sep 2023 19:24:23 +0000
Message-ID: <257123.rc1335233730@nixpkgs.nixlore.dev>
In-Reply-To: <257123.rc1335231797@nixpkgs.nixlore.dev>
References: <257123@nixpkgs.nixlore.dev> <257123.rc1335231797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257123#discussion_r1335233730
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/postman/linux.nix b/pkgs/development/web/postman/linux.nix
> @@ -119,7 +124,7 @@ stdenv.mkDerivation rec {
>      xorg.libxshmfence
>    ];
>  
> -  nativeBuildInputs = [ wrapGAppsHook copyDesktopItems ];
> +  nativeBuildInputs = [ wrapGAppsHook copyDesktopItems  ];

Reverted.
