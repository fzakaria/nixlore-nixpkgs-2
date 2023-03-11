From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vdirsyncer: 0.19.0->0.19.1
Date: Sat, 11 Mar 2023 07:40:35 +0000
Message-ID: <220533.rc1133048269@nixpkgs.nixlore.dev>
In-Reply-To: <220533.patch.16a5e2dd58f8@nixpkgs.nixlore.dev>
References: <220533@nixpkgs.nixlore.dev> <220533.patch.16a5e2dd58f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220533#discussion_r1133048269
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vdirsyncer/default.nix b/pkgs/development/python-modules/vdirsyncer/default.nix
> @@ -24,21 +24,21 @@
> [...]
>    };
> 
>    postPatch = ''
>      substituteInPlace setup.py \
>        --replace "click-log>=0.3.0, <0.4.0" "click-log>=0.3.0, <0.5.0"
> 
> -    sed -i -e '/--cov/d' -e '/--no-cov/d' setup.cfg
> +    sed -i -e '/--cov/d' -e '/--no-cov/d' pyproject.toml

So `format = "pyproject"`?
