From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 112: lua-5.4.3: 1 advisory [6.3]
Date: Thu, 31 Mar 2022 20:01:21 +0000
Message-ID: <166667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166667
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=lua&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=lua+in%3Apath&type=Code)

* [ ] [CVE-2021-44964](https://nvd.nist.gov/vuln/detail/CVE-2021-44964) CVSSv3=6.3 (nixos-21.11, nixos-unstable)

## CVE details

### CVE-2021-44964

Use after free in garbage collector and finalizer of lgc.c in Lua interpreter 5.4.0~5.4.3 allows attackers to perform Sandbox Escape via a crafted script file.

-----
Scanned versions: nixos-21.11: efea022d6fe; nixos-unstable: 710fed5a248.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/166667
