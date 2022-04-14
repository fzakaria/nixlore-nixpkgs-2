From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 113: htmldoc-1.9.14: 1 advisory [5.5]
Date: Thu, 14 Apr 2022 18:08:09 +0000
Message-ID: <168668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168668
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=htmldoc&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=htmldoc+in%3Apath&type=Code)

* [ ] [CVE-2022-24191](https://nvd.nist.gov/vuln/detail/CVE-2022-24191) CVSSv3=5.5 (nixos-21.11)

## CVE details

### CVE-2022-24191

In HTMLDOC 1.9.14, an infinite loop in the gif_read_lzw function can lead to a pointer arbitrarily pointing to heap memory and resulting in a buffer overflow.

-----
Scanned versions: nixos-21.11: a62ce97f92b.

Cc @shanemikel

---
GitHub: https://github.com/NixOS/nixpkgs/issues/168668
