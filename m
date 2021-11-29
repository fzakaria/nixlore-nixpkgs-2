From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 108: uclibc-ng-1.0.38: 1 advisory [9.6]
Date: Mon, 29 Nov 2021 17:39:38 +0000
Message-ID: <147909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147909
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=uclibc-ng&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=uclibc-ng+in%3Apath&type=Code)

* [ ] [CVE-2021-43523](https://nvd.nist.gov/vuln/detail/CVE-2021-43523) CVSSv3=9.6 (nixos-unstable)

## CVE details

### CVE-2021-43523

In uClibc and uClibc-ng before 1.0.39, incorrect handling of special characters in domain names returned by DNS servers via gethostbyname, getaddrinfo, gethostbyaddr, and getnameinfo can lead to output of wrong hostnames (leading to domain hijacking) or injection into applications (leading to remote code execution, XSS, applications crashes, etc.). In other words, a validation step, which is expected in any stub resolver, does not occur.

-----
Scanned versions: nixos-unstable: 942eb9a335b.

Cc @rasendubi

---
GitHub: https://github.com/NixOS/nixpkgs/issues/147909
