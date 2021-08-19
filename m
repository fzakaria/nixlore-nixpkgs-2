From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Use luajit-openresty with Neovim on aarch64-darwin
Date: Thu, 19 Aug 2021 14:18:11 +0000
Message-ID: <134791.rc692155052@nixpkgs.nixlore.dev>
In-Reply-To: <134791.rc692135723@nixpkgs.nixlore.dev>
References: <134791@nixpkgs.nixlore.dev> <134791.rc692135723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134791#discussion_r692155052
X-GitHub-Login: rvolosatovs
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

I wrote the original comment, so I guess I'm kind of biased. :stuck_out_tongue: 
I prefer full URLs, since I can just click them from my terminal and get to the issue without having to either search for it or manually construct the URL given a number. Sometimes I put references to specific comments even, which would probably not work with the suggested approach.
This is really nitpicking though, just a minor inconvenience on my side and therefore fine as-is. Probably we should value consistency here over all else, although I would expect a variety of different approaches throughout the codebase.
