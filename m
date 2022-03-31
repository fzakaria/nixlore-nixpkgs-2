From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 112: htmldoc-1.9.15: 1 advisory [5.5]
Date: Thu, 31 Mar 2022 19:55:50 +0000
Message-ID: <166652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166652
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=htmldoc&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=htmldoc+in%3Apath&type=Code)

* [ ] [CVE-2022-0534](https://nvd.nist.gov/vuln/detail/CVE-2022-0534) CVSSv3=5.5 (nixos-unstable)

## CVE details

### CVE-2022-0534

A vulnerability was found in htmldoc version 1.9.15 where the stack out-of-bounds read takes place in gif_get_code() and occurs when opening a malicious GIF file, which can result in a crash (segmentation fault).

-----
Scanned versions: nixos-unstable: 710fed5a248.

Cc @shanemikel

---
GitHub: https://github.com/NixOS/nixpkgs/issues/166652
