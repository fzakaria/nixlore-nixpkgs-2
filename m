From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 105: glances-3.1.7: 1 advisory [9.8]
Date: Sat, 14 Aug 2021 10:41:07 +0000
Message-ID: <133955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133955
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=glances&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=glances+in%3Apath&type=Code)

* [ ] [CVE-2021-23418](https://nvd.nist.gov/vuln/detail/CVE-2021-23418) CVSSv3=9.8 (nixos-21.05)

## CVE details

### CVE-2021-23418

The package glances before 3.2.1 are vulnerable to XML External Entity (XXE) Injection via the use of Fault to parse untrusted XML data, which is known to be vulnerable to XML attacks.

-----
Scanned versions: nixos-21.05: ad6e733d633.

Cc @jonringer
Cc @k0ral
Cc @primeos

---
GitHub: https://github.com/NixOS/nixpkgs/issues/133955
