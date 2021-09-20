From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 106: dxflib-3.17.0: 1 advisory [8.8]
Date: Mon, 20 Sep 2021 13:15:21 +0000
Message-ID: <138655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138655
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=dxflib&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=dxflib+in%3Apath&type=Code)

* [ ] [CVE-2021-21897](https://nvd.nist.gov/vuln/detail/CVE-2021-21897) CVSSv3=8.8 (nixos-21.05, nixos-unstable)

## CVE details

### CVE-2021-21897

A code execution vulnerability exists in the DL_Dxf::handleLWPolylineData functionality of Ribbonsoft dxflib 3.17.0. A specially-crafted .dxf file can lead to a heap buffer overflow. An attacker can provide a malicious file to trigger this vulnerability.

-----
Scanned versions: nixos-21.05: 6120ac5cd20; nixos-unstable: bc9b956714e.

Cc @7c6f434c

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138655
