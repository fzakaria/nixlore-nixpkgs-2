From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] survex: init at 1.2.44
Date: Wed, 09 Jun 2021 06:51:02 +0000
Message-ID: <126145.rc648015331@nixpkgs.nixlore.dev>
In-Reply-To: <126145.rc647282699@nixpkgs.nixlore.dev>
References: <126145@nixpkgs.nixlore.dev> <126145.rc647282699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126145#discussion_r648015331
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/survex/default.nix b/pkgs/applications/misc/survex/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +  nativeBuildInputs = [ docbook5 x11 libGL libGLU docbook2x autoreconfHook pkg-config wxGTK30-gtk3 ffmpeg proj python (perl532.withPackages (perlPackages: with perlPackages; [ LocalePO ] )) ];
> +
> +  src = builtins.fetchGit {
> +    url = "git://git.survex.com/survex";
> +    rev = "38bc41554efda8c15494ca44e5fc17c8146a077f";
> +    ref = "refs/tags/${version}";
> +  };

Then can we bump the package to 1.2.45 or does something prevent us from doing so?
