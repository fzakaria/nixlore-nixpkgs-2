From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgsStatic.cmocka: build fails
Date: Mon, 30 Jan 2023 18:41:26 +0000
Message-ID: <213623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213623
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
1. nix build .#pkgsStatic.cmocka

### Build log
Logs with tests disabled: https://termbin.com/udmx
Logs with tests enabled: https://termbin.com/t4wo

### Additional context
* Fixing `pkgsStatic.cmocka` fixes tests for `pkgsStatic.libcbor`.
* While problem isn't solved. Made a PR to (1) enable tests, (2) set static flag (3) set broken for static:
  - #213625

### Notify maintainers
@kragniz @rasendubi

---
GitHub: https://github.com/NixOS/nixpkgs/issues/213623
