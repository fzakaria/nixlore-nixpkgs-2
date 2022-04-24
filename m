From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lasso: switch to python3
Date: Sun, 24 Apr 2022 18:39:05 +0000
Message-ID: <169641.rc857163746@nixpkgs.nixlore.dev>
In-Reply-To: <169641.patch.43049e863cce@nixpkgs.nixlore.dev>
References: <169641@nixpkgs.nixlore.dev> <169641.patch.43049e863cce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169641#discussion_r857163746
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/lasso/default.nix b/pkgs/development/libraries/lasso/default.nix
> @@ -1,18 +1,46 @@
> [...]
> +    openssl
> +    python3.pkgs.six
> +    xmlsec
> +    zlib
> +  ];
>  
>    configurePhase = ''
>      ./configure --with-pkg-config=$PKG_CONFIG_PATH \

The configure flags say --disable-python, is it needed at all?
