From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 107: libxsmm-1.16.1: 2 advisories [8.8]
Date: Tue, 26 Oct 2021 12:44:32 +0000
Message-ID: <142992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142992
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=libxsmm&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=libxsmm+in%3Apath&type=Code)

* [ ] [CVE-2021-39536](https://nvd.nist.gov/vuln/detail/CVE-2021-39536) CVSSv3=8.8 (nixos-21.05)
* [ ] [CVE-2021-39535](https://nvd.nist.gov/vuln/detail/CVE-2021-39535) CVSSv3=6.5 (nixos-21.05)

## CVE details

### CVE-2021-39536

An issue was discovered in libxsmm through v1.16.1-93. The JIT code has a heap-based buffer overflow.

### CVE-2021-39535

An issue was discovered in libxsmm through v1.16.1-93. A NULL pointer dereference exists in JIT code. It allows an attacker to cause Denial of Service.

-----
Scanned versions: nixos-21.05: 3b1789322fc.

Cc @chessai

---
GitHub: https://github.com/NixOS/nixpkgs/issues/142992
