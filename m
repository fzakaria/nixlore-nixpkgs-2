From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] souffle: 2.0.2 -> 2.1
Date: Sat, 11 Sep 2021 19:33:18 +0000
Message-ID: <135688.rc706660654@nixpkgs.nixlore.dev>
In-Reply-To: <135688.rc696149215@nixpkgs.nixlore.dev>
References: <135688@nixpkgs.nixlore.dev> <135688.rc696149215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135688#discussion_r706660654
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/souffle/default.nix b/pkgs/development/compilers/souffle/default.nix
> @@ -10,31 +10,30 @@ let
> [...]
>      rev    = version;
> -    sha256 = "1fa6yssgndrln8qbbw2j7j199glxp63irfrz1c2y424rq82mm2r5";
> +    sha256 = "11x3v78kciz8j8p1j0fppzcyl2lbm6ib4svj6a9cwi836p9h3fma";
>    };
>  
> -  nativeBuildInputs = [ autoreconfHook bison flex mcpp doxygen graphviz makeWrapper perl ];
> -  buildInputs = [ ncurses zlib sqlite libffi ];
> +  nativeBuildInputs = [ bison cmake flex lsb-release git mcpp doxygen graphviz makeWrapper perl ];

You did not copy the interesting parts of the log. That only shows that the build failed but now why.
