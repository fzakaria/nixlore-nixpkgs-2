From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 114: rtl_433-21.12: 1 advisory [5.5]
Date: Wed, 11 May 2022 09:35:14 +0000
Message-ID: <172522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172522
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=rtl_433&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=rtl_433+in%3Apath&type=Code)

* [ ] [CVE-2022-27419](https://nvd.nist.gov/vuln/detail/CVE-2022-27419) CVSSv3=5.5 (nixos-unstable)

## CVE details

### CVE-2022-27419

rtl_433 21.12 was discovered to contain a stack overflow in the function acurite_00275rm_decode at /devices/acurite.c. This vulnerability allows attackers to cause a Denial of Service (DoS) via a crafted file.

-----
Scanned versions: nixos-unstable: f419dc5763c.

Cc @earldouglas

---
GitHub: https://github.com/NixOS/nixpkgs/issues/172522
