From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages: update
Date: Tue, 09 Aug 2022 16:07:25 +0000
Message-ID: <185723.rc941534621@nixpkgs.nixlore.dev>
In-Reply-To: <185723.patch.75a6296df608@nixpkgs.nixlore.dev>
References: <185723@nixpkgs.nixlore.dev> <185723.patch.75a6296df608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185723#discussion_r941534621
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
> @@ -184,7 +184,7 @@ buildLuarocksPackage {
>    pname = "cassowary";
>    version = "2.3.2-1";
>    knownRockspec = (fetchurl {
> -    url    = "mirror://luarocks/cassowary-2.3.2-1.rockspec";
> +    url    = "https://raw.githubusercontent.com/rocks-moonscript-org/moonrocks-mirror/master/cassowary-2.3.2-1.rockspec";

damn this updater that keeps chaning the urls, if you wanna fix this, please go ahead, meanwhile can we avoid the change ? with `git add -p` for instance
