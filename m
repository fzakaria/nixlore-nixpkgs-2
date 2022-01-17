From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 110: htmldoc-1.9.12: 1 advisory [7.8]
Date: Mon, 17 Jan 2022 10:23:00 +0000
Message-ID: <155330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155330
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=htmldoc&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=htmldoc+in%3Apath&type=Code)

* [ ] [CVE-2021-43579](https://nvd.nist.gov/vuln/detail/CVE-2021-43579) CVSSv3=7.8 (nixos-21.11)

## CVE details

### CVE-2021-43579

A stack-based buffer overflow in image_load_bmp() in HTMLDOC <= 1.9.13 results in remote code execution if the victim converts an HTML document linking to a crafted BMP file.

-----
Scanned versions: nixos-21.11: 3ddd960a3b5.

Cc @shanemikel

---
GitHub: https://github.com/NixOS/nixpkgs/issues/155330
