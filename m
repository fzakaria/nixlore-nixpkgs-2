From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cypress: add updateScript
Date: Tue, 13 Apr 2021 13:40:27 +0000
Message-ID: <110562.rc612457148@nixpkgs.nixlore.dev>
In-Reply-To: <110562.patch.57454d5d19d1@nixpkgs.nixlore.dev>
References: <110562@nixpkgs.nixlore.dev> <110562.patch.57454d5d19d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110562#discussion_r612457148
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/cypress/default.nix b/pkgs/development/web/cypress/default.nix
> @@ -1,24 +1,24 @@
> [...]
>  
> -  buildInputs = with xorg; [
> -    libXScrnSaver libXdamage libXtst
> -  ] ++ [
> -    nss gtk2 alsaLib gnome2.GConf gtk3 unzip
> -  ];
> +  buildInputs = with xorg; [ libXScrnSaver libXdamage libXtst ]
> +    ++ [ nss gtk2 alsaLib gnome2.GConf gtk3 unzip ];

Is unzip run at build time? If so it needs to go to nativeBuildInputs.
