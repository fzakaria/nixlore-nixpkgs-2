From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.luaunit: init at 3.4-1
Date: Tue, 02 Aug 2022 21:09:50 +0000
Message-ID: <184892.rc936029629@nixpkgs.nixlore.dev>
In-Reply-To: <184892.patch.d2df402db76e@nixpkgs.nixlore.dev>
References: <184892@nixpkgs.nixlore.dev> <184892.patch.d2df402db76e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184892#discussion_r936029629
X-GitHub-Login: teto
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

there should be a "maintainer" line here
