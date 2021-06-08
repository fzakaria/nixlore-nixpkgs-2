From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] survex: init at 1.2.44
Date: Tue, 08 Jun 2021 15:18:58 +0000
Message-ID: <126145.rc647546727@nixpkgs.nixlore.dev>
In-Reply-To: <126145.rc647282699@nixpkgs.nixlore.dev>
References: <126145@nixpkgs.nixlore.dev> <126145.rc647282699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126145#discussion_r647546727
X-GitHub-Login: MatthewCroughan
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

It is an official mirror, yes.
