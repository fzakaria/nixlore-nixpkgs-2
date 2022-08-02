From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imhex: init at 1.19.3
Date: Tue, 02 Aug 2022 15:02:11 +0000
Message-ID: <184488.rc935708600@nixpkgs.nixlore.dev>
In-Reply-To: <184488.rc935684648@nixpkgs.nixlore.dev>
References: <184488@nixpkgs.nixlore.dev> <184488.rc935684648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184488#discussion_r935708600
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/imhex/default.nix b/pkgs/applications/editors/imhex/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +    glfw3
> +    gtk3
> +    jansson
> +    libGLU
> +    mbedtls
> +    nlohmann_json
> +    yara
> +  ];

By the way, could we seperate plugins from this drv like pass, fcitx5 and others or add some options to control it?
