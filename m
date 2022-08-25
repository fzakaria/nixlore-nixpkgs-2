From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] luarocks add sqlite
Date: Thu, 25 Aug 2022 09:26:50 +0000
Message-ID: <178158.rc954734219@nixpkgs.nixlore.dev>
In-Reply-To: <178158.rc954283913@nixpkgs.nixlore.dev>
References: <178158@nixpkgs.nixlore.dev> <178158.rc954283913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178158#discussion_r954734219
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lua-5/build-lua-package.nix b/pkgs/development/interpreters/lua-5/build-lua-package.nix
> @@ -97,26 +99,30 @@ let
> [...]
>    name = namePrefix + pname + "-" + version;
>  
> -  buildInputs = [ wrapLua lua.pkgs.luarocks ]
> +  nativeBuildInputs = [
> +    wrapLua
> +    lua.pkgs.luarocks
> +  ]
>      ++ buildInputs

Can I let you deal with this, not sure I understand your comment apart that it's linked with cross platform building ?
