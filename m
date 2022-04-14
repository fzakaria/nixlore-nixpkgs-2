From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 113: radare2-5.6.4: 3 advisories [7.5]
Date: Thu, 14 Apr 2022 18:18:52 +0000
Message-ID: <168686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168686
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=radare2&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=radare2+in%3Apath&type=Code)

* [ ] [CVE-2022-1061](https://nvd.nist.gov/vuln/detail/CVE-2022-1061) CVSSv3=7.5 (nixos-unstable)
* [ ] [CVE-2022-1207](https://nvd.nist.gov/vuln/detail/CVE-2022-1207) CVSSv3=6.6 (nixos-unstable)
* [ ] [CVE-2022-1052](https://nvd.nist.gov/vuln/detail/CVE-2022-1052) CVSSv3=5.5 (nixos-unstable)

## CVE details

### CVE-2022-1061

Heap Buffer Overflow in parseDragons in GitHub repository radareorg/radare2 prior to 5.6.8.

### CVE-2022-1207

Out-of-bounds read in GitHub repository radareorg/radare2 prior to 5.6.8. This vulnerability allows attackers to read sensitive information from outside the allocated buffer boundary.

### CVE-2022-1052

Heap Buffer Overflow in iterate_chained_fixups in GitHub repository radareorg/radare2 prior to 5.6.6.

-----
Scanned versions: nixos-unstable: ff9efb0724d.

Cc @7c6f434c
Cc @arkivm
Cc @makefu
Cc @mic92

---
GitHub: https://github.com/NixOS/nixpkgs/issues/168686
