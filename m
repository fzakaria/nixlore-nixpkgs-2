From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 106: wolfssl-4.7.0: 1 advisory [5.9]
Date: Mon, 20 Sep 2021 13:21:56 +0000
Message-ID: <138703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138703
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=wolfssl&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=wolfssl+in%3Apath&type=Code)

* [ ] [CVE-2021-38597](https://nvd.nist.gov/vuln/detail/CVE-2021-38597) CVSSv3=5.9 (nixos-21.05)

## CVE details

### CVE-2021-38597

wolfSSL before 4.8.1 incorrectly skips OCSP verification in certain situations of irrelevant response data that contains the NoCheck extension.

-----
Scanned versions: nixos-21.05: 6120ac5cd20.

Cc @mcmtroffaes

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138703
