From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] bump luarocks packages
Date: Sun, 22 Oct 2023 10:46:38 +0000
Message-ID: <258819.rc1367881552@nixpkgs.nixlore.dev>
In-Reply-To: <258819.rc1365798051@nixpkgs.nixlore.dev>
References: <258819@nixpkgs.nixlore.dev> <258819.rc1365798051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258819#discussion_r1367881552
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -386,6 +387,11 @@ with prev;
>      ];
>    });
>  
> +  # lua-resty-session =  prev.lua-resty-session.overrideAttrs (oa: {
> +  #   # lua_pack and lua-ffi-zlib are unpackaged, causing this package to not evaluate
> +  #   meta.broken = true;
> +  # });

let's do this once this PR reaches master
