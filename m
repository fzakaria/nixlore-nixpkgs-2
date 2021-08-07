From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corrscope: 0.7.0 -> 0.7.1
Date: Sat, 07 Aug 2021 21:37:10 +0000
Message-ID: <132333.rc684680424@nixpkgs.nixlore.dev>
In-Reply-To: <132333.patch.c9f1c1380e25@nixpkgs.nixlore.dev>
References: <132333@nixpkgs.nixlore.dev> <132333.patch.c9f1c1380e25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132333#discussion_r684680424
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/corrscope/default.nix b/pkgs/applications/video/corrscope/default.nix
> @@ -1,31 +1,40 @@
> [...]
> +  ];
> 
>    nativeBuildInputs = [ wrapQtAppsHook ];
> 
>    buildInputs = [ ffmpeg qtbase ];
> 
> -  propagatedBuildInputs = with python3Packages; [ appdirs attrs click matplotlib numpy pyqt5 ruamel_yaml ];
> +  propagatedBuildInputs = with python3Packages; [ appdirs atomicwrites attrs click matplotlib numpy poetry-core pyqt5 ruamel_yaml ];

poetry-core should be in natibeBuildInputs.
