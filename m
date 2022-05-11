From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 114: htmldoc-1.9.15: 1 advisory [7.8]
Date: Wed, 11 May 2022 09:24:06 +0000
Message-ID: <172495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172495
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=htmldoc&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=htmldoc+in%3Apath&type=Code)

* [ ] [CVE-2022-28085](https://nvd.nist.gov/vuln/detail/CVE-2022-28085) CVSSv3=7.8 (nixos-unstable)

## CVE details

### CVE-2022-28085

A flaw was found in htmldoc commit 31f7804. A heap buffer overflow in the function pdf_write_names in ps-pdf.cxx may lead to arbitrary code execution and Denial of Service (DoS).

-----
Scanned versions: nixos-unstable: f419dc5763c.

Cc @shanemikel

---
GitHub: https://github.com/NixOS/nixpkgs/issues/172495
