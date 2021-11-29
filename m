From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 108: libxls-1.6.2: 1 advisory [6.5]
Date: Mon, 29 Nov 2021 14:59:48 +0000
Message-ID: <147889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147889
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=libxls&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=libxls+in%3Apath&type=Code)

* [ ] [CVE-2021-27836](https://nvd.nist.gov/vuln/detail/CVE-2021-27836) CVSSv3=6.5 (nixos-21.05, nixos-unstable)

## CVE details

### CVE-2021-27836

An issue was discoverered in in function xls_getWorkSheet in xls.c in libxls 1.6.2, allows attackers to cause a denial of service, via a crafted XLS file.

-----
Scanned versions: nixos-21.05: 4f37689c8a2; nixos-unstable: 942eb9a335b.

Cc @abbradar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/147889
