From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nvim: vim plugins not found
Date: Fri, 19 Nov 2021 22:51:36 +0000
Message-ID: <146696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146696
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

As a successor of #145980 - fugitive is not found although linked in the nvim package configuration.


From the issue linked above:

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

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.155, NixOS, 21.05.git.9e86f5f7a19 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(m): `""`
 - channels(root): `""`
 - nixpkgs: `/var/src/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/146696
