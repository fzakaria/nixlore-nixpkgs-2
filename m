From: "xfnw" <xfnw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bepasty: 0.5.0 -> 1.1.0
Date: Fri, 12 May 2023 14:14:24 +0000
Message-ID: <231311.rc1192435784@nixpkgs.nixlore.dev>
In-Reply-To: <231311.patch.13d5bbfd03eb@nixpkgs.nixlore.dev>
References: <231311@nixpkgs.nixlore.dev> <231311.patch.13d5bbfd03eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231311#discussion_r1192435784
X-GitHub-Login: xfnw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xstatic-asciinema-player/default.nix b/pkgs/development/python-modules/xstatic-asciinema-player/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    sha256 = "sha256-yA6WC067St82Dm6StaCKdWrRBhmNemswetIO8iodfcw=";
> +  };
> +
> +  # no tests implemented
> +  doCheck = false;
> +
> +  meta = with lib;{
> +    homepage = "https://github.com/asciinema/asciinema-player";

the meta.homepage for this and xstatic-font-awesome, despite being the same as the ones listed at pypi, seem to point to the wrong place? those pages neither mention XStatic nor python

https://github.com/python-xstatic/asciinema-player and https://github.com/python-xstatic/font-awesome look to be closer from some googling
