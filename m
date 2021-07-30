From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 104: libressl-3.1.5: 2 advisories [7.1]
Date: Fri, 30 Jul 2021 19:34:07 +0000
Message-ID: <132137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132137
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=libressl&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=libressl+in%3Apath&type=Code)

* [ ] [CVE-2019-25048](https://nvd.nist.gov/vuln/detail/CVE-2019-25048) CVSSv3=7.1 (nixos-21.05, nixos-unstable)
* [ ] [CVE-2019-25049](https://nvd.nist.gov/vuln/detail/CVE-2019-25049) CVSSv3=7.1 (nixos-21.05, nixos-unstable)

## CVE details

### CVE-2019-25048

LibreSSL 2.9.1 through 3.2.1 has a heap-based buffer over-read in do_print_ex (called from asn1_item_print_ctx and ASN1_item_print).

### CVE-2019-25049

LibreSSL 2.9.1 through 3.2.1 has an out-of-bounds read in asn1_item_print_ctx (called from asn1_template_print_ctx).

-----
Scanned versions: nixos-21.05: 2262d7863a6; nixos-unstable: 1905f5f2e55.

Cc @fpletz
Cc @thoughtpolice

---
GitHub: https://github.com/NixOS/nixpkgs/issues/132137
