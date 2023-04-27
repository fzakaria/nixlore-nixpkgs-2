From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildLuarocksPackage: fixes attributes being ignored
Date: Thu, 27 Apr 2023 15:48:17 +0000
Message-ID: <228023.rc1179373277@nixpkgs.nixlore.dev>
In-Reply-To: <228023.patch.ac0e0bd902ac@nixpkgs.nixlore.dev>
References: <228023@nixpkgs.nixlore.dev> <228023.patch.ac0e0bd902ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228023#discussion_r1179373277
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lua-5/build-lua-package.nix b/pkgs/development/interpreters/lua-5/build-lua-package.nix
> @@ -200,15 +200,15 @@ let
>    '';
>  
>    passthru = {
> -    inherit lua; # The lua interpreter
> -  };
> +    lua = lua;

there's no reason to change `inherit lua`
