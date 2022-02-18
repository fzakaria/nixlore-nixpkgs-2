From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 111: clamav-0.103.3: 1 advisory [7.5]
Date: Fri, 18 Feb 2022 15:21:02 +0000
Message-ID: <160641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160641
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=clamav&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=clamav+in%3Apath&type=Code)

* [ ] [CVE-2022-20698](https://nvd.nist.gov/vuln/detail/CVE-2022-20698) CVSSv3=7.5 (nixos-unstable)

## CVE details

### CVE-2022-20698

A vulnerability in the OOXML parsing module in Clam AntiVirus (ClamAV) Software version 0.104.1 and LTS version 0.103.4 and prior versions could allow an unauthenticated, remote attacker to cause a denial of service condition on an affected device. The vulnerability is due to improper checks that may result in an invalid pointer read. An attacker could exploit this vulnerability by sending a crafted OOXML file to an affected device. An exploit could allow the attacker to cause the ClamAV scanning process to crash, resulting in a denial of service condition.

-----
Scanned versions: nixos-unstable: 5aaed40d22f.

Cc @fpletz
Cc @globin
Cc @qknight
Cc @robberer

---
GitHub: https://github.com/NixOS/nixpkgs/issues/160641
