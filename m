From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages: update most generated packages
Date: Sat, 16 Jan 2021 16:34:03 +0000
Message-ID: <109487.rc558953305@nixpkgs.nixlore.dev>
In-Reply-To: <109487.patch.0ebb14822f24@nixpkgs.nixlore.dev>
References: <109487@nixpkgs.nixlore.dev> <109487.patch.0ebb14822f24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109487#discussion_r558953305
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

this redirects to https://github.com/sile-typesetter/cassowary.lua 
This was changed in e1f6f37dc9c7477bf514447fc4807e1dd4be68ce and wrongly merged because one should edit those in maintainers/scripts/luarocks-packages.csv instead. Would you mind porting the changes to the csv file instead ?
