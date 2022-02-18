From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 111: yara-4.1.3: 1 advisory [5.5]
Date: Fri, 18 Feb 2022 15:50:48 +0000
Message-ID: <160720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160720
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=yara&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=yara+in%3Apath&type=Code)

* [ ] [CVE-2021-45429](https://nvd.nist.gov/vuln/detail/CVE-2021-45429) CVSSv3=5.5 (nixos-21.11, nixos-unstable)

## CVE details

### CVE-2021-45429

A Buffer Overflow vulnerablity exists in VirusTotal YARA git commit: 605b2edf07ed8eb9a2c61ba22eb2e7c362f47ba7 via yr_set_configuration in yara/libyara/libyara.c, which could cause a Denial of Service.

-----
Scanned versions: nixos-21.11: 2128d0aa28e; nixos-unstable: 5aaed40d22f.

Cc @fabaff

---
GitHub: https://github.com/NixOS/nixpkgs/issues/160720
