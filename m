From: "algorithmiker" <algorithmiker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: neovim
Date: Sun, 06 Aug 2023 21:42:28 +0000
Message-ID: <247585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247585
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
- build neovim by:
`
nix build github:NixOS/nixpkgs/5faab29808a2d72f4ee0c44c8e850e4e6ada972f#neovim
`

**NEOVIM_UNWRAPPED FROM THE SAME REVISION WORKS FINE**

(latest unstable currently)
### Build log
```
this derivation will be built:
  /nix/store/v7bz5phv731zpys2y7g3mfijfxhnjkim-neovim-0.9.1.drv
building '/nix/store/v7bz5phv731zpys2y7g3mfijfxhnjkim-neovim-0.9.1.drv'...
neovim> substituteStream(): WARNING: pattern 'Name=Neovim' doesn't match anything in file '/nix/store/m8walnvbazdfl0aza26j614xx734rsvg-neovim-unwrapped-0.9.1/share/applications/nvim.desktop'
neovim> Generating remote plugin manifest
neovim> /nix/store/xxah79nrnf27blvj23390wf59afhpdja-neovim-0.9.1/bin/nvim-wrapper: line 28: /nix/store/m8walnvbazdfl0aza26j614xx734rsvg-neovim-unwrapped-0.9.1/bin/nvim: Success
neovim> Generating rplugin.vim failed!
```
### Additional context

Add any other context about the problem here.

### Notify maintainers
@manveru
@rvolosatovs

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.2, NixOS, 23.11 (Tapir), 23.11.20230805.5faab29`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - nixpkgs: `/nix/store/jkd86nm1y8ihxh8yj9h4c366121hrgq9-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/247585
