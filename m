From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 111: wolfssl-5.0.0: 1 advisory [9.1]
Date: Fri, 18 Feb 2022 15:50:42 +0000
Message-ID: <160717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160717
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=wolfssl&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=wolfssl+in%3Apath&type=Code)

* [ ] [CVE-2022-23408](https://nvd.nist.gov/vuln/detail/CVE-2022-23408) CVSSv3=9.1 (nixos-21.11)

## CVE details

### CVE-2022-23408

wolfSSL 5.x before 5.1.1 uses non-random IV values in certain situations. This affects connections (without AEAD) using AES-CBC or DES3 with TLS 1.1 or 1.2 or DTLS 1.1 or 1.2. This occurs because of misplaced memory initialization in BuildMessage in internal.c.

-----
Scanned versions: nixos-21.11: 2128d0aa28e.

Cc @fabaff

---
GitHub: https://github.com/NixOS/nixpkgs/issues/160717
