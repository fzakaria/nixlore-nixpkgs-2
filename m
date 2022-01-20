From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.octo-nvim: init at 2022-01-13
Date: Thu, 20 Jan 2022 01:57:23 +0000
Message-ID: <155181.c1017041747@nixpkgs.nixlore.dev>
In-Reply-To: <155181@nixpkgs.nixlore.dev>
References: <155181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155181#issuecomment-1017041747
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It is an alias. Let's use the correct attribute ("vim2nix") in pkgs/test/vim/default.nix:
> 
> ```
>   ### vim tests
>   ##################
>   vim_with_vim2nix = vim_configurable.customize {
>     name = "vim"; vimrcConfig.vam.pluginDictionaries = [ "vim-addon-vim2nix" ];
>   };
> ```
> 
> Not sure why it fails though.

nixpkgs-review disabled aliases which always reveals strange bugs.

---

#155766
