From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Improvements to qgis and grass packaging, introduce qgis-ltr derivation
Date: Fri, 17 Dec 2021 12:13:55 +0000
Message-ID: <150286.rc771349377@nixpkgs.nixlore.dev>
In-Reply-To: <150286.patch.ca2311b625c6@nixpkgs.nixlore.dev>
References: <150286@nixpkgs.nixlore.dev> <150286.patch.ca2311b625c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150286#discussion_r771349377
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/qgis/unwrapped-ltr.nix b/pkgs/applications/gis/qgis/unwrapped-ltr.nix
> @@ -0,0 +1,140 @@
> [...]
> +    pygments
> +    pyqt5
> +    sip_4
> +    owslib
> +    six
> +  ];
> +in mkDerivation rec {
> +  version = "3.16.14";

3.16.15 is out
