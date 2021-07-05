From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Mon, 05 Jul 2021 00:33:02 +0000
Message-ID: <119719.rc663578922@nixpkgs.nixlore.dev>
In-Reply-To: <119719.rc619718850@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev> <119719.rc619718850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#discussion_r663578922
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/seahub/default.nix b/pkgs/development/python-modules/seahub/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    qrcode
> +    pysearpc
> +    seaserv
> +  ];
> +
> +  installPhase = ''
> +    cp -dr --no-preserve='ownership' . $out/
> +    wrapProgram $out/manage.py \

Ugly but necessary then. I consider this to be resolved.
