From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.cnvkit: Change to use pytest and build on current master
Date: Thu, 18 May 2023 11:23:53 +0000
Message-ID: <231118.rc1197703947@nixpkgs.nixlore.dev>
In-Reply-To: <231118.patch.f72734a16dd8@nixpkgs.nixlore.dev>
References: <231118@nixpkgs.nixlore.dev> <231118.patch.f72734a16dd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231118#discussion_r1197703947
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pomegranate/default.nix b/pkgs/development/python-modules/pomegranate/default.nix
> @@ -5,34 +5,54 @@
> [...]
> -    rev = "0652e955c400bc56df5661db3298a06854c7cce8";
> -    sha256 = "16g49nl2bgnh6nh7bd21s393zbksdvgp9l13ww2diwhplj6hlly3";
> +    rev = "v${version}";
> +    hash = "sha256-EnxKlRRfsOIDLAhYOq7bUSbI/NvPoSyYCZ9D5VCXFGQ=";
>    };
>  
> -  propagatedBuildInputs = [ numpy scipy cython networkx joblib pyyaml ];
> +  propagatedBuildInputs = [ numpy scipy torch networkx scikit-learn apricot-select ];

One per line here, too.
