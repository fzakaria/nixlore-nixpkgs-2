From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: make usage of luaPackages less confusing
Date: Thu, 13 Oct 2022 11:52:22 +0000
Message-ID: <195732.rc994544976@nixpkgs.nixlore.dev>
In-Reply-To: <195732.rc994002038@nixpkgs.nixlore.dev>
References: <195732@nixpkgs.nixlore.dev> <195732.rc994002038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195732#discussion_r994544976
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lua-5/build-lua-package.nix b/pkgs/development/interpreters/lua-5/build-lua-package.nix
> @@ -106,15 +93,30 @@ let
> [...]
> +        inherit rocksSubdir;
> +        inherit requiredLuaRocks;
> +      };
> +      in
> +        ''
> +        ${generatedConfig}
> +        ${extraConfig}
> +        '';

I will incorporate your suggestion and repush later today to see if it fixes the manual generation check
