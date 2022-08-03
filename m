From: "lockejan" <lockejan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.luaunit: init at 3.4-1
Date: Wed, 03 Aug 2022 06:32:41 +0000
Message-ID: <184892.rc936284834@nixpkgs.nixlore.dev>
In-Reply-To: <184892.rc936029629@nixpkgs.nixlore.dev>
References: <184892@nixpkgs.nixlore.dev> <184892.rc936029629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184892#discussion_r936284834
X-GitHub-Login: lockejan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
> @@ -2138,6 +2138,31 @@ buildLuarocksPackage {
> [...]
> +
> +  disabled = with lua; (luaOlder "5.1") || (luaAtLeast "5.5");
> +  propagatedBuildInputs = [ lua lua ];
> +
> +  meta = {
> +    homepage = "http://github.com/bluebird75/luaunit";
> +    description = "A unit testing framework for Lua";
> +    license.fullName = "BSD";

done
