From: "lockejan" <lockejan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.protobuf: init at 0.4.0
Date: Tue, 02 Aug 2022 20:34:42 +0000
Message-ID: <184637.rc936003694@nixpkgs.nixlore.dev>
In-Reply-To: <184637.rc935999303@nixpkgs.nixlore.dev>
References: <184637@nixpkgs.nixlore.dev> <184637.rc935999303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184637#discussion_r936003694
X-GitHub-Login: lockejan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -456,4 +456,5 @@ with prev;
>  
>    # aliases
>    cjson = prev.lua-cjson;
> +  protobuf = prev.lua-protobuf;

Okay, then I misinterpreted that one. Thought it was for convenience when using the pkg.
Updated.
