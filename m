From: "bandithedoge" <bandithedoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vim-plugins: update.py fails with a lot of 404 errors
Date: Wed, 01 Dec 2021 18:48:07 +0000
Message-ID: <148177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148177
X-GitHub-Login: bandithedoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The `update.py` script gives nothing but 404 errors.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `./update.py --add "echasnovski/mini.nvim"`

### Expected behavior
The script adds a plugin and updates others.

### Screenshots
![Screen Shot 2021-12-01 at 19 46 12](https://user-images.githubusercontent.com/26331682/144294950-dd459dc6-778d-4e45-83b4-30ffd0173fa3.png)

### Additional context
Happens both when using my own API token and `--proc 1`.

### Metadata
```console
 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.6.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.5pre20211126_55275fc`
 - channels(bandithedoge): `"darwin, home-manager"`
 - channels(root): `"nixpkgs-21.11pre330454.9cae36cff14"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/148177
