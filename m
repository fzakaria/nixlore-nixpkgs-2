From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wrapGAppsHook fixes
Date: Wed, 19 Apr 2023 06:39:28 +0000
Message-ID: <227005.rc1170871166@nixpkgs.nixlore.dev>
In-Reply-To: <227005.patch.50d922a5aeaf@nixpkgs.nixlore.dev>
References: <227005@nixpkgs.nixlore.dev> <227005.patch.50d922a5aeaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227005#discussion_r1170871166
X-GitHub-Login: wegank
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

```suggestion
  buildInputs = [ qtbase qtscript poppler zlib qtwebengine ];
  nativeBuildInputs = [ pkg-config poppler qmake wrapGAppsHook ];
```
