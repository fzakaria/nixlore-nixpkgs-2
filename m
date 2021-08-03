From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corrscope: 0.7.0 -> 0.7.1
Date: Tue, 03 Aug 2021 05:19:19 +0000
Message-ID: <132333.rc681441775@nixpkgs.nixlore.dev>
In-Reply-To: <132333.rc680535785@nixpkgs.nixlore.dev>
References: <132333@nixpkgs.nixlore.dev> <132333.rc680535785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132333#discussion_r681441775
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/corrscope/default.nix b/pkgs/applications/video/corrscope/default.nix
> @@ -1,31 +1,28 @@
> [...]
>    };
> 
> -  postPatch = ''
> -    substituteInPlace setup.py \
> -      --replace 'attrs>=18.2.0,<19.0.0' 'attrs>=18.2.0' \
> -      --replace 'numpy>=1.15,<2.0,!=1.19.4' 'numpy>=1.15,<2.0'
> -  '';
> +  format = "wheel";

It's built with poetry, I couldn't figure out how to package that so I initially went with pypi instead. I can check if something about out poetry support improved.
