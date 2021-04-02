From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sphinx_rtd_theme: 0.4.3 -> 0.5.1
Date: Fri, 02 Apr 2021 19:23:15 +0000
Message-ID: <118180.rc606383717@nixpkgs.nixlore.dev>
In-Reply-To: <118180.rc605443883@nixpkgs.nixlore.dev>
References: <118180@nixpkgs.nixlore.dev> <118180.rc605443883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118180#discussion_r606383717
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx_rtd_theme/default.nix b/pkgs/development/python-modules/sphinx_rtd_theme/default.nix
> @@ -8,25 +8,26 @@
> [...]
> -    sha256 = "728607e34d60456d736cc7991fd236afb828b21b82f956c5ea75f94c8414040a";
> +    sha256 = "19c31qhfiqbm6y7mamglrc2mc7l6n4lasb8jry01lc67l3nqk9pd";
>    };
>  
>    propagatedBuildInputs = [ sphinx ];
>  
>    checkInputs = [ readthedocs-sphinx-ext pytest ];
> +  CI=1;

I don't understand what you mean. It is exported for the build and required by the build. Are you saying you would prefer to patch the build script?
