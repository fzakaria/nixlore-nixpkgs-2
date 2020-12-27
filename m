From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.wxPython_4_0: build on darwin
Date: Sun, 27 Dec 2020 01:37:55 +0000
Message-ID: <97101.rc549051565@nixpkgs.nixlore.dev>
In-Reply-To: <97101.rc549050900@nixpkgs.nixlore.dev>
References: <97101@nixpkgs.nixlore.dev> <97101.rc549050900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97101#discussion_r549051565
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wxPython/4.0.nix b/pkgs/development/python-modules/wxPython/4.0.nix
> @@ -26,8 +29,16 @@ buildPythonPackage rec {
>  
>    doCheck = false;
>  
> -  nativeBuildInputs = [ pkgconfig which doxygen wxGTK ];
> -  buildInputs = [ ncurses wxGTK.gtk ];
> +  nativeBuildInputs = [ pkgconfig which doxygen ]

I'll have to check that, did that package name change recently? Right now it is passed as `pkgconfig` in the arguments...
