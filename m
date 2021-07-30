From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 104: wolfssl-4.7.0: 1 advisory [9.8]
Date: Fri, 30 Jul 2021 19:34:33 +0000
Message-ID: <132161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132161
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=wolfssl&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=wolfssl+in%3Apath&type=Code)

* [ ] [CVE-2021-37155](https://nvd.nist.gov/vuln/detail/CVE-2021-37155) CVSSv3=9.8 (nixos-21.05, nixos-unstable)

## CVE details

### CVE-2021-37155

wolfSSL 4.6.x through 4.7.x before 4.8.0 does not produce a failure outcome when the serial number in an OCSP request differs from the serial number in the OCSP response.

-----
Scanned versions: nixos-21.05: 2262d7863a6; nixos-unstable: 1905f5f2e55.

Cc @mcmtroffaes

---
GitHub: https://github.com/NixOS/nixpkgs/issues/132161
