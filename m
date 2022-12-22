From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] luaPlugins.lua-resty-lrucache: init at 0.13; luaPlugins.lua-resty-core: init at 0.1.24
Date: Thu, 22 Dec 2022 02:09:49 +0000
Message-ID: <206813.rc1055017154@nixpkgs.nixlore.dev>
In-Reply-To: <206813.rc1052313962@nixpkgs.nixlore.dev>
References: <206813@nixpkgs.nixlore.dev> <206813.rc1052313962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206813#discussion_r1055017154
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
> @@ -59,6 +59,46 @@ in
>    # a fork of luarocks used to generate nix lua derivations from rockspecs
>    luarocks-nix = callPackage ../development/tools/misc/luarocks/luarocks-nix.nix { };
>  
> + lua-resty-core = callPackage ({ fetchFromGitHub }: buildLuaPackage rec {

Those are unofficial outdated uploads. For lua-resty-lrucache the version on rocks is 0.09 and 0.13 in the repo.
