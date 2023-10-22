From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] bump luarocks packages
Date: Sun, 22 Oct 2023 10:44:16 +0000
Message-ID: <258819.rc1367881230@nixpkgs.nixlore.dev>
In-Reply-To: <258819.rc1365809162@nixpkgs.nixlore.dev>
References: <258819@nixpkgs.nixlore.dev> <258819.rc1365809162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258819#discussion_r1367881230
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -514,8 +520,19 @@ with prev;
> [...]
> +      url    = "mirror://luarocks/readline-3.2-0.rockspec";
> +      sha256 = "1r0sgisxm4xd1r6i053iibxh30j7j3rcj4wwkd8rzkj8nln20z24";
> +    }).outPath;
> +    src = fetchurl {
> +      url    = "http://www.pjb.com.au/comp/lua/readline-3.2.tar.gz";
> +      sha256 = "1mk9algpsvyqwhnq7jlw4cgmfzj30l7n2r6ak4qxgdxgc39f48k4";
> +    };
> +

like for vimPlugins, the source is broken so I've stopped it from being generated. I've actually changed the rockspec url `url    = "http://www.pjb.com.au/comp/lua/readline-3.2.tar.gz";` to `url    = "http://pjb.com.au/comp/lua/readline-3.2.tar.gz";`
