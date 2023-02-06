From: "EjPlatzer" <EjPlatzer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nushell: fails to build on x86_64-darwin
Date: Mon, 06 Feb 2023 04:26:48 +0000
Message-ID: <214872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214872
X-GitHub-Login: EjPlatzer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install nix on x86_64-darwin
2. Enable experimental features nix-command and flakes
3. Attempt to install nushell v0.75.0 via `nix profile install nixpkgs#nushell`.

### Build log
```
[log here if short otherwise a link to a gist](https://gist.github.com/EjPlatzer/077e1625908508c3c41b94423555ac23)
```
### Notify maintainers
@Br1ght0ne  @JohnTitor @marsam

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
user ~
❯ nix-shell -p nix-info --run "nix-info -m"
error: file 'nixpkgs' was not found in the Nix search path (add it using $NIX_PATH or -I)

       at «string»:1:25:

            1| {...}@args: with import <nixpkgs> args; (pkgs.runCommandCC or pkgs.runCommand) "shell" { buildInputs = [ (nix-info) ]; } ""
             |                         ^
(use '--show-trace' to show detailed location information)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/214872
