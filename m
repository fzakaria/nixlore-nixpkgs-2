From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 108: gmp-6.2.1: 1 advisory [7.5]
Date: Mon, 29 Nov 2021 14:59:21 +0000
Message-ID: <147877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147877
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=gmp&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=gmp+in%3Apath&type=Code)

* [ ] [CVE-2021-43618](https://nvd.nist.gov/vuln/detail/CVE-2021-43618) CVSSv3=7.5 (nixos-21.05, nixos-unstable)

## CVE details

### CVE-2021-43618

GNU Multiple Precision Arithmetic Library (GMP) through 6.2.1 has an mpz/inp_raw.c integer overflow and resultant buffer overflow via crafted input, leading to a segmentation fault on 32-bit platforms.

-----
Scanned versions: nixos-21.05: 4f37689c8a2; nixos-unstable: 942eb9a335b.

Cc @peti
Cc @vrthra

---
GitHub: https://github.com/NixOS/nixpkgs/issues/147877
