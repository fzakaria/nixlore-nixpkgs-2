From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] himalaya-vim: fix broken build
Date: Mon, 06 Sep 2021 09:30:19 +0000
Message-ID: <136872.rc702752751@nixpkgs.nixlore.dev>
In-Reply-To: <136872.patch.99e969ab1502@nixpkgs.nixlore.dev>
References: <136872@nixpkgs.nixlore.dev> <136872.patch.99e969ab1502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136872#discussion_r702752751
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -51,7 +51,7 @@
>  , CoreFoundation
>  , CoreServices
>  
> -# nvim-treesitter dependencies
> +  # nvim-treesitter dependencies

Hmm... I guess these don't need to be in the diff, _but_ this file was run through `nixpkgs-fmt` _and_ the other comments line up to match this.
