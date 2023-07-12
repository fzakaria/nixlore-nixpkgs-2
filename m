From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qownnotes: 23.6.6 -> 23.7.1
Date: Wed, 12 Jul 2023 20:54:52 +0000
Message-ID: <243123.rc1261715619@nixpkgs.nixlore.dev>
In-Reply-To: <243123.patch.710613e53936@nixpkgs.nixlore.dev>
References: <243123@nixpkgs.nixlore.dev> <243123.patch.710613e53936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243123#discussion_r1261715619
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/qownnotes/default.nix b/pkgs/applications/office/qownnotes/default.nix
> @@ -19,14 +19,14 @@
> [...]
>    inherit pname appname version;
>  
>    src = fetchurl {
> -    url = "https://download.tuxfamily.org/${pname}/src/${pname}-${version}.tar.xz";
> -    hash = "sha256-UXEnoe8TovzghKtEXDis5Gk93oDEyJhhNXMnGaK5VXI=";
> +    url = "https://github.com/pbek/QOwnNotes/releases/download/v${version}/qownnotes-${version}.tar.xz";
> +    hash = "sha256-xrt9xeBANcrTf84YR8jLDZkoTAQ4SXrlGsVJPXCefqw=";
>    };

actually since you are now using gitHub for releases you should also change this to the fetchFromGItHub wrapper
