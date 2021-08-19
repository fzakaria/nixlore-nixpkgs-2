From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Use luajit-openresty with Neovim on aarch64-darwin
Date: Thu, 19 Aug 2021 16:44:19 +0000
Message-ID: <134791.rc692311191@nixpkgs.nixlore.dev>
In-Reply-To: <134791.rc692135723@nixpkgs.nixlore.dev>
References: <134791@nixpkgs.nixlore.dev> <134791.rc692135723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134791#discussion_r692311191
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27971,31 +27971,9 @@ with pkgs;
> [...]
> -    #         no file '/usr/local/lib/lua/5.1/luarocks.so'
> -    #         no file '/nix/store/3s6c509q9vvq3db87rfi7qa38wzxwz8w-luajit-2.1.0-2021-05-29/lib/lua/5.1/luarocks.so'
> -    #         no file '/usr/local/lib/lua/5.1/loadall.so')
> -    # make: *** [GNUmakefile:57: luarocks] Error 1
> -    #
> -    # See https://github.com/NixOS/nixpkgs/issues/129099
> -    # Possibly related: https://github.com/neovim/neovim/issues/7879
> +    # See issues #129099 and #128959 on https://github.com/NixOS/nixpkgs

Please use the full links
