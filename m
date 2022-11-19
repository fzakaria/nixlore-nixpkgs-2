From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.pystray: Add appindicator support
Date: Sat, 19 Nov 2022 03:23:21 +0000
Message-ID: <199761.rc1027026229@nixpkgs.nixlore.dev>
In-Reply-To: <199761.patch.aba2c391f1fb@nixpkgs.nixlore.dev>
References: <199761@nixpkgs.nixlore.dev> <199761.patch.aba2c391f1fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199761#discussion_r1027026229
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pystray/default.nix b/pkgs/development/python-modules/pystray/default.nix
> @@ -12,8 +22,8 @@ buildPythonPackage rec {
>      sha256 = "sha256-8B178MSe4ujlnGBmQhIu+BoAh1doP9V5cL0ermLQTvs=";
>    };
>  
> -  nativeBuildInputs = [ sphinx ];
> -  propagatedBuildInputs = [ pillow xlib six ];
> +  nativeBuildInputs = [ gobject-introspection sphinx ];
> +  propagatedBuildInputs = [ pillow xlib six pygobject3 gtk3 libayatana-appindicator ];

Are the scripts in $out/bin now double wrapped?
