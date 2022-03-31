From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 112: ghostscript-9.53.3: 1 advisory [9.9]
Date: Thu, 31 Mar 2022 19:50:13 +0000
Message-ID: <166637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166637
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=ghostscript&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=ghostscript+in%3Apath&type=Code)

* [ ] [CVE-2021-3781](https://nvd.nist.gov/vuln/detail/CVE-2021-3781) CVSSv3=9.9 (nixos-21.11)

## CVE details

### CVE-2021-3781

A trivial sandbox (enabled with the `-dSAFER` option) escape flaw was found in the ghostscript interpreter by injecting a specially crafted pipe command. This flaw allows a specially crafted document to execute arbitrary commands on the system in the context of the ghostscript interpreter. The highest threat from this vulnerability is to confidentiality, integrity, as well as system availability.

-----
Scanned versions: nixos-21.11: efea022d6fe.

Cc @viric

---
GitHub: https://github.com/NixOS/nixpkgs/issues/166637
