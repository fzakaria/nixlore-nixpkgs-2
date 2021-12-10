From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Emacs with nativecomp fails to build
Date: Fri, 10 Dec 2021 16:07:10 +0000
Message-ID: <150085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150085
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Running `nix-build -E '(import ./. {}).emacs.override {nativeComp = true;}'` in nixpkgs fails.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Fetch a recent nixpkgs
2. `nix-build -E '(import ./. {}).emacs.override {nativeComp = true;}'`
3. Observe

### Expected behavior
I wanted Emacs to build and hopefully be a bit faster (:


### Additional context
[Log for `/nix/store/pwn94hy09nv9rgg40b1hgy1fhw984w8l-emacs-27.2.drv`](https://i.ckie.dev/VrMwrej.txt)

### Notify maintainers
I don't see a `meta.maintainers` so @adisbladis 

### Metadata

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: emacs
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/150085
