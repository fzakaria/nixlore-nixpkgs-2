From: "gpanders" <gpanders@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Installing neovim with nix-env: Assertion failed: (size_ < capacity_), function push_back, file src/libexpr/attr-set.hh, line 54
Date: Wed, 28 Apr 2021 16:21:22 +0000
Message-ID: <121048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121048
X-GitHub-Login: gpanders
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I'm trying to install `neovim` with `nix-env`:
```
$ nix-env -i neovim
installing 'neovim-0.4.4'
Assertion failed: (size_ < capacity_), function push_back, file src/libexpr/attr-set.hh, line 54.
```
**To Reproduce**
Steps to reproduce the behavior:
1. Install neovim with `nix-env -i neovim`

**Expected behavior**
Neovim installs successfully.

**Screenshots**
N/A

**Additional context**
I am able to install other packages. This is the first package that I've seen this happen with.

**Notify maintainers**

**Metadata**
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.6.0, macOS 10.15.7`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.10`
 - channels(greande): `"nixpkgs-21.05pre285827.267761cf444"`
 - nixpkgs: `/Users/greande/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: neovim
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/121048
