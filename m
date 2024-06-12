From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ansicolors: init at 1.0.2
Date: Wed, 12 Jun 2024 21:56:17 +0000
Message-ID: <244830.rc1637154164@nixpkgs.nixlore.dev>
In-Reply-To: <244830.patch.f6283363705b@nixpkgs.nixlore.dev>
References: <244830@nixpkgs.nixlore.dev> <244830.patch.f6283363705b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244830#discussion_r1637154164
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
> @@ -31,6 +31,28 @@ buildLuarocksPackage {
> [...]
> +  };
> +
> +  disabled = luaOlder "5.1";
> +
> +  meta = {
> +    homepage = "https://github.com/kikito/ansicolors.lua";
> +    description = "Library for color Manipulation.";
> +    license.fullName = "MIT <http://opensource.org/licenses/MIT>";

weird that you dont appear as a maintainer here and in csv. Bug in luarocks nix ? it will be updated on next update anyway.
