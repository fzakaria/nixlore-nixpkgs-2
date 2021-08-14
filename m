From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 105: glibc-2.32-48: 1 advisory [9.1]
Date: Sat, 14 Aug 2021 10:41:07 +0000
Message-ID: <133956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133956
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=glibc&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=glibc+in%3Apath&type=Code)

* [ ] [CVE-2021-35942](https://nvd.nist.gov/vuln/detail/CVE-2021-35942) CVSSv3=9.1 (nixos-21.05)

## CVE details

### CVE-2021-35942

The wordexp function in the GNU C Library (aka glibc) through 2.33 may crash or read arbitrary memory in parse_param (in posix/wordexp.c) when called with an untrusted, crafted pattern, potentially resulting in a denial of service or disclosure of information. This occurs because atoi was used but strtoul should have been used to ensure correct calculations.

-----
Scanned versions: nixos-21.05: ad6e733d633.

Cc @edolstra
Cc @ma27

---
GitHub: https://github.com/NixOS/nixpkgs/issues/133956
