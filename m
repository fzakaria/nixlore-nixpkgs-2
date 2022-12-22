From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] luaPlugins.lua-resty-lrucache: init at 0.13; luaPlugins.lua-resty-core: init at 0.1.24
Date: Thu, 22 Dec 2022 02:11:24 +0000
Message-ID: <206813.rc1055017866@nixpkgs.nixlore.dev>
In-Reply-To: <206813.rc1052312346@nixpkgs.nixlore.dev>
References: <206813@nixpkgs.nixlore.dev> <206813.rc1052312346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206813#discussion_r1055017866
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/generic/default.nix b/pkgs/development/lua-modules/generic/default.nix
> @@ -2,25 +2,24 @@
>  
>  { disabled ? false
>  , propagatedBuildInputs ? [ ]
> +, makeFlags ? [ ]

It was required for the luarocks versions of the packages. I think we should keep them to make it easier to overwrite the makeFlags passed to packages generated from luarocks.
