From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages: update most generated packages
Date: Thu, 28 Jan 2021 08:19:54 +0000
Message-ID: <109487.rc565896919@nixpkgs.nixlore.dev>
In-Reply-To: <109487.rc558953305@nixpkgs.nixlore.dev>
References: <109487@nixpkgs.nixlore.dev> <109487.rc558953305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109487#discussion_r565896919
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
> @@ -155,9 +155,9 @@ cassowary = buildLuarocksPackage {
>    propagatedBuildInputs = [ lua penlight ];
>  
>    meta = with lib; {
> -    homepage = "https://github.com/sile-typesetter/cassowary.lua";
> -    description = "The cassowary constraint solver";
> -    maintainers = with maintainers; [ marsam alerque ];
> +    homepage = "https://github.com/simoncozens/cassowary.lua";

I've added you as a maintainer already, the homepage is generated via the rockspec: we can override it but would be best to fix the upstream rockspec.
