From: "seam345" <seam345@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wrapGAppsHook fixes
Date: Wed, 19 Apr 2023 07:46:58 +0000
Message-ID: <227005.rc1170951441@nixpkgs.nixlore.dev>
In-Reply-To: <227005.rc1170871166@nixpkgs.nixlore.dev>
References: <227005@nixpkgs.nixlore.dev> <227005.rc1170871166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227005#discussion_r1170951441
X-GitHub-Login: seam345
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/texmaker/default.nix b/pkgs/applications/editors/texmaker/default.nix
> @@ -9,7 +9,7 @@ mkDerivation rec {
>      sha256 = "0qczc2r01vhap11xmqizwbq21ggn4yjrxim8iqjxaq9w1rg2x9dz";
>    };
>  
> -  buildInputs = [ qtbase qtscript poppler zlib qtwebengine ];
> +  buildInputs = [ qtbase qtscript poppler zlib qtwebengine wrapGAppsHook ];
>    nativeBuildInputs = [ pkg-config poppler qmake ];

Opps thanks for spotting :)

Updated in latest push https://github.com/NixOS/nixpkgs/pull/227005/files#diff-6d83d8c41bdb1c85cf61904fbcc3d39b9f4fc7d1e46a9f7143b800c9a626a737R13
