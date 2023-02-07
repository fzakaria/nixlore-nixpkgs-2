From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgagroal: init at 1.5.1
Date: Tue, 07 Feb 2023 01:33:17 +0000
Message-ID: <214645.rc1098085850@nixpkgs.nixlore.dev>
In-Reply-To: <214645.rc1098085741@nixpkgs.nixlore.dev>
References: <214645@nixpkgs.nixlore.dev> <214645.rc1098085741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214645#discussion_r1098085850
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/pgagroal/default.nix b/pkgs/development/tools/database/pgagroal/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    hash = "sha256-d6icEYlk0qnzmoP/mvSmTw16YfIYWc2WbY7sKguX7Ug=";
> +  };
> +
> +  patches = [ ./do-not-search-libatomic.patch ];
> +
> +  nativeBuildInputs = [ cmake docutils ];
> +
> +  buildInputs = [ libev openssl systemd ];

That way we can support darwin and more?
