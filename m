From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 114: lua-5.4.3: 1 advisory [9.1]
Date: Wed, 11 May 2022 09:29:19 +0000
Message-ID: <172500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172500
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=lua&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=lua+in%3Apath&type=Code)

* [ ] [CVE-2022-28805](https://nvd.nist.gov/vuln/detail/CVE-2022-28805) CVSSv3=9.1 (nixos-21.11, nixos-unstable)

## CVE details

### CVE-2022-28805

singlevar in lparser.c in Lua through 5.4.4 lacks a certain luaK_exp2anyregup call, leading to a heap-based buffer over-read that might affect a system that compiles untrusted Lua code.

-----
Scanned versions: nixos-21.11: 3c5ae9be1f1; nixos-unstable: f419dc5763c.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/172500
