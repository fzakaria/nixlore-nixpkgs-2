From: "mrene" <mrene@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limesuite: fix darwin build
Date: Sun, 23 Jul 2023 02:16:40 +0000
Message-ID: <243817.rc1271370555@nixpkgs.nixlore.dev>
In-Reply-To: <243817.rc1265509557@nixpkgs.nixlore.dev>
References: <243817@nixpkgs.nixlore.dev> <243817.rc1265509557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243817#discussion_r1271370555
X-GitHub-Login: mrene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/limesuite/default.nix b/pkgs/applications/radio/limesuite/default.nix
> @@ -2,7 +2,7 @@
>  , sqlite, wxGTK32, libusb1, soapysdr
>  , mesa_glu, libX11, gnuplot, fltk
>  , GLUT
> -, withGui ? true
> +, withGui ? !stdenv.isDarwin

comment added
