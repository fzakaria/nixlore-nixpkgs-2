From: "aither64" <aither64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bepasty: 0.5.0 -> 1.1.0
Date: Fri, 12 May 2023 18:34:25 +0000
Message-ID: <231311.rc1192685038@nixpkgs.nixlore.dev>
In-Reply-To: <231311.rc1192435784@nixpkgs.nixlore.dev>
References: <231311@nixpkgs.nixlore.dev> <231311.rc1192435784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231311#discussion_r1192685038
X-GitHub-Login: aither64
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

Yeah, I took homepage links from pypi. xstatic packages are just wrappers of static files taken out of other projects... so I'm not sure. I've changed it to package sources as you've found them.
