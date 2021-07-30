From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 104: djvulibre-3.5.28: 5 advisories [7.8]
Date: Fri, 30 Jul 2021 19:27:16 +0000
Message-ID: <132114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132114
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=djvulibre&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=djvulibre+in%3Apath&type=Code)

* [ ] [CVE-2021-3500](https://nvd.nist.gov/vuln/detail/CVE-2021-3500) CVSSv3=7.8 (nixos-21.05, nixos-unstable)
* [ ] [CVE-2021-32490](https://nvd.nist.gov/vuln/detail/CVE-2021-32490) CVSSv3=7.8 (nixos-21.05, nixos-unstable)
* [ ] [CVE-2021-32491](https://nvd.nist.gov/vuln/detail/CVE-2021-32491) CVSSv3=7.8 (nixos-21.05, nixos-unstable)
* [ ] [CVE-2021-32492](https://nvd.nist.gov/vuln/detail/CVE-2021-32492) CVSSv3=7.8 (nixos-21.05, nixos-unstable)
* [ ] [CVE-2021-32493](https://nvd.nist.gov/vuln/detail/CVE-2021-32493) CVSSv3=7.8 (nixos-21.05, nixos-unstable)

## CVE details

### CVE-2021-3500

A flaw was found in djvulibre-3.5.28 and earlier. A Stack overflow in function DJVU::DjVuDocument::get_djvu_file() via crafted djvu file may lead to application crash and other consequences.

### CVE-2021-32490

A flaw was found in djvulibre-3.5.28 and earlier. An out of bounds write in function DJVU::filter_bv() via crafted djvu file may lead to application crash and other consequences.

### CVE-2021-32491

A flaw was found in djvulibre-3.5.28 and earlier. An integer overflow in function render() in tools/ddjvu via crafted djvu file may lead to application crash and other consequences.

### CVE-2021-32492

A flaw was found in djvulibre-3.5.28 and earlier. An out of bounds read in function DJVU::DataPool::has_data() via crafted djvu file may lead to application crash and other consequences.

### CVE-2021-32493

A flaw was found in djvulibre-3.5.28 and earlier. A heap buffer overflow in function DJVU::GBitmap::decode() via crafted djvu file may lead to application crash and other consequences.

-----
Scanned versions: nixos-21.05: 2262d7863a6; nixos-unstable: 1905f5f2e55.

Cc @Anton-Latukha

---
GitHub: https://github.com/NixOS/nixpkgs/issues/132114
