From: "xfnw" <xfnw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bepasty: 0.5.0 -> 1.1.0
Date: Fri, 12 May 2023 13:31:53 +0000
Message-ID: <231311.rc1192384426@nixpkgs.nixlore.dev>
In-Reply-To: <231311.patch.13d5bbfd03eb@nixpkgs.nixlore.dev>
References: <231311@nixpkgs.nixlore.dev> <231311.patch.13d5bbfd03eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231311#discussion_r1192384426
X-GitHub-Login: xfnw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xstatic-asciinema-player/default.nix b/pkgs/development/python-modules/xstatic-asciinema-player/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  };
> +
> +  # no tests implemented
> +  doCheck = false;
> +
> +  meta = with lib;{
> +    homepage = "https://github.com/asciinema/asciinema-player";
> +    description = "asciinema-player packaged for python";

please capitalize meta.description
