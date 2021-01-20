From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: maintainers/scripts/update-luarocks-packages uses stdenv.lib instead of lib and urls as non-strings
Date: Wed, 20 Jan 2021 12:56:44 +0000
Message-ID: <110157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110157
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried adding to `maintainers/scripts/luarocks-packages.csv`, then running `maintainers/scripts/update-luarocks-packages` and noticed in the diff this still uses `stdenv.lib`, and non-string URLs. 

**To Reproduce**
Steps to reproduce the behavior:
1. `maintainers/scripts/update-luarocks-packages pkgs/development/lua-modules/generated-packages.nix`
2. `git diff`

**Expected behavior**
The diff shouldn't contain non-string URLs, and not use `lib` via `stdenv.lib`.

**Notify maintainers**
@thoughtpolice 
@Shados 
@teto

---
GitHub: https://github.com/NixOS/nixpkgs/issues/110157
