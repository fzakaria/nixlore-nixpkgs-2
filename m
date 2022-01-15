From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] treewide: cleanup love related packages
Date: Sat, 15 Jan 2022 17:14:48 +0000
Message-ID: <155106.rc785333926@nixpkgs.nixlore.dev>
In-Reply-To: <155106.patch.cf1d0dd79d74@nixpkgs.nixlore.dev>
References: <155106@nixpkgs.nixlore.dev> <155106.patch.cf1d0dd79d74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155106#discussion_r785333926
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -565,6 +566,9 @@ mapAliases ({
>    lua5_1_sockets = lua51Packages.luasocket; # added 2017-05-02
>    lua5_expat = luaPackages.luaexpat; # added 2017-05-02
>    lua5_sec = luaPackages.luasec; # added 2017-05-02
> +  love_0_7 = throw "love_0_8 was removed because it very old engine and no longer used by any package in nixpkgs"; # added 2022-01-15

it (used) an old engine
