From: "foosinn" <foosinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot access :FZF from within neovim anymore
Date: Tue, 21 Dec 2021 11:49:18 +0000
Message-ID: <90715.c998714596@nixpkgs.nixlore.dev>
In-Reply-To: <90715@nixpkgs.nixlore.dev>
References: <90715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90715#issuecomment-998714596
X-GitHub-Login: foosinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, seems to be still broken for me. I am using the syntax from the wiki to install it:

```nix
    packages.myNvim = with pkgs.vimPlugins; {
      start = [
        airline
        easymotion
        editorconfig-vim
        fzf
        fzf-lsp-nvim
        LanguageClient-neovim
        ncm2
        nnn-vim
        surround
        syntastic
        vim-addon-nix
        vim-highlightedyank
        vim-which-key
      ];
    };
```

Is there anything i missed?
