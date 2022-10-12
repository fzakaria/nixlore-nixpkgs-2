From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: webkitgtk: avoid special character in derivation name (equal sign)
Date: Wed, 12 Oct 2022 23:14:12 +0000
Message-ID: <195739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195739
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/4ac2ab5cabbd2d1b6598869c123c6fd8e4ed235e/pkgs/development/libraries/webkitgtk/default.nix#L72

example store path

```
/nix/store/99a9lmdlvw0nqxnw44i1818gr1rd53mx-webkitgtk-2.38.0+abi=4.0
```

should be `abi-4.0` no?

ping: nixos gnome maintainers

@NixOS/gnome (team mention is not working)
@bobby285271
@hedning
@jtojnar
@dasj19
@maxeaubrey

---
GitHub: https://github.com/NixOS/nixpkgs/issues/195739
