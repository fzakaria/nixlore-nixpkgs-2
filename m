From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 111: librecad-2.2.0-rc2: 2 advisories [8.8]
Date: Fri, 18 Feb 2022 15:33:49 +0000
Message-ID: <160668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160668
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=librecad&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=librecad+in%3Apath&type=Code)

* [ ] [CVE-2021-45341](https://nvd.nist.gov/vuln/detail/CVE-2021-45341) CVSSv3=8.8 (nixos-21.11, nixos-unstable)
* [ ] [CVE-2021-45342](https://nvd.nist.gov/vuln/detail/CVE-2021-45342) CVSSv3=7.8 (nixos-21.11, nixos-unstable)

## CVE details

### CVE-2021-45341

A buffer overflow vulnerability in CDataMoji of the jwwlib component of LibreCAD 2.2.0-rc3 and older allows an attacker to achieve Remote Code Execution using a crafted JWW document.

### CVE-2021-45342

A buffer overflow vulnerability in CDataList of the jwwlib component of LibreCAD 2.2.0-rc3 and older allows an attacker to achieve Remote Code Execution using a crafted JWW document.

-----
Scanned versions: nixos-21.11: 2128d0aa28e; nixos-unstable: 5aaed40d22f.

Cc @Kiwi
Cc @viric

---
GitHub: https://github.com/NixOS/nixpkgs/issues/160668
