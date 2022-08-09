From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.nfd: init at scm-1
Date: Tue, 09 Aug 2022 16:08:54 +0000
Message-ID: <185715.rc941536116@nixpkgs.nixlore.dev>
In-Reply-To: <185715.patch.5bc45c9f57b1@nixpkgs.nixlore.dev>
References: <185715@nixpkgs.nixlore.dev> <185715.patch.5bc45c9f57b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185715#discussion_r941536116
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/nfd/default.nix b/pkgs/development/lua-modules/nfd/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    (substituteAll {
> +      src = ./zenity.patch;
> +      inherit zenity;
> +    })
> +  ];
> +  rockspecDir = "lua";
> +
> +  extraVariables.LUA_LIBDIR = "${lua5_1}/lib";

this should use lua, not lua5_1
