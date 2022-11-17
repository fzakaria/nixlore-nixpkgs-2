From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] gpxsee: 11.6 -> 11.8
Date: Thu, 17 Nov 2022 16:28:49 +0000
Message-ID: <201440.rc1025420901@nixpkgs.nixlore.dev>
In-Reply-To: <201440@nixpkgs.nixlore.dev>
References: <201440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201440#discussion_r1025420901
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gpxsee/default.nix b/pkgs/applications/misc/gpxsee/default.nix
> @@ -19,14 +36,18 @@ stdenv.mkDerivation rec {
> [...]
> +    qtpositioning
> +    qtsvg
> +    qt5compat
> +  ]);
>  
>    nativeBuildInputs = [ qmake qttools wrapQtAppsHook ];
>  
> -  preConfigure = ''

Why you removed translations?
