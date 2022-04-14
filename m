From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 113: advancecomp-2.1: 1 advisory [7.8]
Date: Thu, 14 Apr 2022 18:07:37 +0000
Message-ID: <168654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168654
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=advancecomp&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=advancecomp+in%3Apath&type=Code)

* [ ] [CVE-2019-8383](https://nvd.nist.gov/vuln/detail/CVE-2019-8383) CVSSv3=7.8 (nixos-21.11, nixos-unstable)

## CVE details

### CVE-2019-8383

An issue was discovered in AdvanceCOMP through 2.1. An invalid memory address occurs in the function adv_png_unfilter_8 in lib/png.c. It can be triggered by sending a crafted file to a binary. It allows an attacker to cause a Denial of Service (Segmentation fault) or possibly have unspecified other impact when a victim opens a specially crafted file.

-----
Scanned versions: nixos-21.11: a62ce97f92b; nixos-unstable: ff9efb0724d.

Cc @7c6f434c

---
GitHub: https://github.com/NixOS/nixpkgs/issues/168654
