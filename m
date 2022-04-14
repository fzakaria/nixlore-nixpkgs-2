From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 113: re2c-2.2: 1 advisory [9.8]
Date: Thu, 14 Apr 2022 18:18:55 +0000
Message-ID: <168687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168687
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=re2c&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=re2c+in%3Apath&type=Code)

* [ ] [CVE-2022-23901](https://nvd.nist.gov/vuln/detail/CVE-2022-23901) CVSSv3=9.8 (nixos-21.11)

## CVE details

### CVE-2022-23901

A stack overflow re2c 2.2 exists due to infinite recursion issues in src/dfa/dead_rules.cc.

-----
Scanned versions: nixos-21.11: a62ce97f92b.

Cc @thoughtpolice

---
GitHub: https://github.com/NixOS/nixpkgs/issues/168687
