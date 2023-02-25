From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lua5_3_compat: lua is not built with LUA_COMPAT_MATHLIB
Date: Sat, 25 Feb 2023 11:54:38 +0000
Message-ID: <218227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218227
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/4047ca8c651e2747cedf31997c1f046373ece103/pkgs/development/interpreters/lua-5/interpreter.nix#L92

The LUA_COMPAT_ALL option was removed, so we need to set `LUA_COMPAT_5_2` when building 5.3 to enable compat.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/218227
