From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgsMusl.xterm: build fails
Date: Mon, 06 Feb 2023 00:11:38 +0000
Message-ID: <214842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214842
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
1. nix build .#pkgsMusl.xterm

### Build log
```
./main.c:805:34: error: ‘TAB3’ undeclared here (not in a function); did you mean ‘TAB0’
```
Full logs: https://termbin.com/0znw

### Additional context
Errors happen when building for musl, dynamic.

### Notify maintainers
@nequissimus @vrthra

### References

* Alpine package: https://git.alpinelinux.org/aports/tree/community/xterm?h=master
* Nixpkgs package: https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/terminal-emulators/xterm/default.nix

---
GitHub: https://github.com/NixOS/nixpkgs/issues/214842
