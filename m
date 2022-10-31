From: "64z3r" <64z3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SIGSEGV when trying to open unstable VSCode/VSCodium in conda-shell environment
Date: Mon, 31 Oct 2022 19:06:04 +0000
Message-ID: <198829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198829
X-GitHub-Login: 64z3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
SIGSEGV when trying to open unstable VSCode/VSCodium in conda-shell environment.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enter conda-shell environment.
2. Run "codium ." (but also with "code .")

### Expected behavior
Open VSCode/VSCodium without SIGSEGV (as in stable version).

### Additional context
Only happens with unstable versions. Works as expected with the stable version of VSCode/VSCodium.

### Notify maintainers
@Synthetica9
@turion
@bobby285271 
@eadwu
@maxeaubrey 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.06 MiB download, 0.30 MiB unpacked):
  /nix/store/x8mymrkpsmpwyvqssjbwsq851kscf1kw-bash-interactive-5.1-p16-dev
copying path '/nix/store/x8mymrkpsmpwyvqssjbwsq851kscf1kw-bash-interactive-5.1-p16-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.75, NixOS, 22.05 (Quokka), 22.05.3900.26eb67abc9a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/198829
