From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 112: liblouis-3.19.0: 1 advisory [7.8]
Date: Thu, 31 Mar 2022 19:56:07 +0000
Message-ID: <166660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166660
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=liblouis&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=liblouis+in%3Apath&type=Code)

* [ ] [CVE-2022-26981](https://nvd.nist.gov/vuln/detail/CVE-2022-26981) CVSSv3=7.8 (nixos-21.11)

## CVE details

### CVE-2022-26981

Liblouis through 3.21.0 has a buffer overflow in compilePassOpcode in compileTranslationTable.c (called, indirectly, by tools/lou_checktable.c).

-----
Scanned versions: nixos-21.11: efea022d6fe.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/166660
