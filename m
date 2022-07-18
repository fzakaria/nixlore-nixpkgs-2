From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: netcoredbg fails to build
Date: Mon, 18 Jul 2022 18:13:23 +0000
Message-ID: <181998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181998
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build *netcoredbg*

### Build log
https://gist.github.com/mdarocha/2625e779c17587bfe6010f8bfa7d410d

### Notify maintainers

@leo60228

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.53, NixOS, 22.11 (Raccoon), 22.11.20220716.8f48571`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - nixpkgs: `/nix/store/a885zpv9ys2p2x7qnzqvxlsy321mclip-source`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/181998
