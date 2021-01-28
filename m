From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages: update most generated packages
Date: Thu, 28 Jan 2021 05:54:14 +0000
Message-ID: <109487.rc565837234@nixpkgs.nixlore.dev>
In-Reply-To: <109487.rc558953305@nixpkgs.nixlore.dev>
References: <109487@nixpkgs.nixlore.dev> <109487.rc558953305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109487#discussion_r565837234
X-GitHub-Login: alerque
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

Sure can do. Sorry I missed this ping earlier.
