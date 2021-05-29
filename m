From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papi: 5.6.0 -> 6.0.0.1
Date: Sat, 29 May 2021 01:12:30 +0000
Message-ID: <124223.rc641869171@nixpkgs.nixlore.dev>
In-Reply-To: <124223.r671700540@nixpkgs.nixlore.dev>
References: <124223@nixpkgs.nixlore.dev> <124223.r671700540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124223#discussion_r641869171
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/benchmark/papi/5.7.nix b/pkgs/development/libraries/science/benchmark/papi/5.7.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchurl {
> +    url = "https://bitbucket.org/icl/papi/get/papi-5-7-0-t.tar.gz";
> +    sha256 = "1i7gin71rm00gxvfw0fgfglm58y0zks04frzw01fh45x6n5p8rk4";
> +  };
> +
> +  preConfigure = ''
> +    cd src
> +  '';

Please use sourceRoot if possible.
