From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 105: folly-2021.01.25.00: 1 advisory [9.8]
Date: Sat, 14 Aug 2021 10:41:05 +0000
Message-ID: <133953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133953
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=folly&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=folly+in%3Apath&type=Code)

* [ ] [CVE-2021-24036](https://nvd.nist.gov/vuln/detail/CVE-2021-24036) CVSSv3=9.8 (nixos-21.05)

## CVE details

### CVE-2021-24036

Passing an attacker controlled size when creating an IOBuf could cause integer overflow, leading to an out of bounds write on the heap with the possibility of remote code execution. This issue affects versions of folly prior to v2021.07.22.00. This issue affects HHVM versions prior to 4.80.5, all versions between 4.81.0 and 4.102.1, all versions between 4.103.0 and 4.113.0, and versions 4.114.0, 4.115.0, 4.116.0, 4.117.0, 4.118.0 and 4.118.1.

-----
Scanned versions: nixos-21.05: ad6e733d633.

Cc @abbradar
Cc @pierreis

---
GitHub: https://github.com/NixOS/nixpkgs/issues/133953
