From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GCL segfaults on errors
Date: Sun, 12 Mar 2023 14:12:19 +0000
Message-ID: <220836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220836
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`gcl` segfaults

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix run nixpkgs#gcl` / `nix run nixpkgs#gcl_2_6_13_pre`
2. `(require 'foo)`
3. Segfault

### Expected behavior

Entry into the Common Lisp debugger

### Notify maintainers
@7c6f434c

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.81, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(kpg): `"nix-cl, nixpkgs-21.11.tar.gz"`
 - channels(root): `""`
 - nixpkgs: `/home/kpg/.nix-defexpr/channels/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/220836
