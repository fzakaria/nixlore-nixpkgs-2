From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (n)vim plugins building does not work on unstable
Date: Mon, 15 Nov 2021 19:14:36 +0000
Message-ID: <145980.c969233363@nixpkgs.nixlore.dev>
In-Reply-To: <145980@nixpkgs.nixlore.dev>
References: <145980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145980#issuecomment-969233363
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my case it is

```nix
  packages.nixbundle.start = with (pkgs.vimPlugins // plugins); [
    vim-trailing-whitespace
    vim-signify
    fugitive
    undotree
    vim-toml
    Tabular
    editorconfig-vim
    vim-signature
    rust-vim
    vinegar
    ultisnips
    vim-snippets

    Tagbar
    vim-addon-nix
    vim-markbar
    fzf-preview

    ncm2
    ncm2-ultisnips
    ncm2-bufword
    ncm2-path
    ncm2-tmux
    ncm2-look
    ncm2-otherbuf

    unstable.vimPlugins.vim-which-key
    papercolor-theme
  ];

  packages.nixbundle.opt = with pkgs.vimPlugins; [
    LanguageClient-neovim
  ];
```

And I do not see that there is anything duplicated...
