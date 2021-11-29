From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 108: lua-5.4.3: 1 advisory [5.5]
Date: Mon, 29 Nov 2021 14:59:50 +0000
Message-ID: <147890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147890
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=lua&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=lua+in%3Apath&type=Code)

* [ ] [CVE-2021-43519](https://nvd.nist.gov/vuln/detail/CVE-2021-43519) CVSSv3=5.5 (nixos-21.05, nixos-unstable)

## CVE details

### CVE-2021-43519

Stack overflow in lua_resume of ldo.c in Lua Interpreter 5.1.0~5.4.4 allows attackers to perform a Denial of Service via a crafted script file.

-----
Scanned versions: nixos-21.05: 4f37689c8a2; nixos-unstable: 942eb9a335b.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/147890
