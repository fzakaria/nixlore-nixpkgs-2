From: "viniciusmuller" <viniciusmuller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mitscheme doesn't work (probably FHS problems)
Date: Tue, 14 Sep 2021 22:47:40 +0000
Message-ID: <137916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137916
X-GitHub-Login: viniciusmuller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
mit-scheme errors out when trying to invoking its binary.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install pkgs.mitscheme from nixpkgs master
2. Run it with `scheme` or `mit-scheme`

### Additional context
Error log
```
❯ mit-scheme
mit-scheme: can't find a readable default for option --band.
        searched for file all.com in these directories:
        /usr/local/lib/mit-scheme-x86-64-11.2

Inconsistency detected.
```

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.63, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210908_3c56f62`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

Maintainer information:
mitscheme has no maintaner :(

---
GitHub: https://github.com/NixOS/nixpkgs/issues/137916
