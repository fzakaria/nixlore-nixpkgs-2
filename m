From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trillian-im: init at 6.3.0.1
Date: Fri, 24 Jun 2022 04:01:38 +0000
Message-ID: <178514.rc905697745@nixpkgs.nixlore.dev>
In-Reply-To: <178514.rc903255170@nixpkgs.nixlore.dev>
References: <178514@nixpkgs.nixlore.dev> <178514.rc903255170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178514#discussion_r905697745
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/trillian-im/default.nix b/pkgs/applications/networking/instant-messengers/trillian-im/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +    librsvg
> +    libzip
> +    openssl
> +    webkitgtk
> +    libappindicator-gtk3
> +  ];
> +
> +  unpackPhase = "true";

Switched for `dontUnpack = true;`.
