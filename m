From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 107: faust-0.9.90: 1 advisory [5.5]
Date: Tue, 26 Oct 2021 11:56:33 +0000
Message-ID: <142965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142965
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=faust&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=faust+in%3Apath&type=Code)

* [ ] [CVE-2021-32275](https://nvd.nist.gov/vuln/detail/CVE-2021-32275) CVSSv3=5.5 (nixos-21.05, nixos-unstable)

## CVE details

### CVE-2021-32275

An issue was discovered in faust through v2.30.5. A NULL pointer dereference exists in the function CosPrim::computeSigOutput() located in cosprim.hh. It allows an attacker to cause Denial of Service.

-----
Scanned versions: nixos-21.05: 3b1789322fc; nixos-unstable: 34ad3ffe08a.

Cc @magnetophon
Cc @pmahoney

---
GitHub: https://github.com/NixOS/nixpkgs/issues/142965
