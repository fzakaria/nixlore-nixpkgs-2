From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 113: vyper-0.3.1: 1 advisory [7.5]
Date: Thu, 14 Apr 2022 18:19:08 +0000
Message-ID: <168692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168692
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=vyper&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=vyper+in%3Apath&type=Code)

* [ ] [CVE-2022-24787](https://nvd.nist.gov/vuln/detail/CVE-2022-24787) CVSSv3=7.5 (nixos-unstable)

## CVE details

### CVE-2022-24787

Vyper is a Pythonic Smart Contract Language for the Ethereum Virtual Machine. In version 0.3.1 and prior, bytestrings can have dirty bytes in them, resulting in the word-for-word comparisons giving incorrect results. Even without dirty nonzero bytes, two bytestrings can compare to equal if one ends with `"\x00"` because there is no comparison of the length. A patch is available and expected to be part of the 0.3.2 release. There are currently no known workarounds.

-----
Scanned versions: nixos-unstable: ff9efb0724d.

Cc @siraben

---
GitHub: https://github.com/NixOS/nixpkgs/issues/168692
