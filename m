From: "r-k-b" <r-k-b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cypress: add updateScript
Date: Sun, 02 May 2021 00:37:16 +0000
Message-ID: <110562.rc624587701@nixpkgs.nixlore.dev>
In-Reply-To: <110562.rc612457148@nixpkgs.nixlore.dev>
References: <110562@nixpkgs.nixlore.dev> <110562.rc612457148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110562#discussion_r624587701
X-GitHub-Login: r-k-b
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

I've rebased this PR, cutting out the changes to the version number & hash, leaving only the addition of the UpdateScript.
