From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 114: e2fsprogs-1.46.5: 1 advisory [7.8]
Date: Wed, 11 May 2022 09:22:12 +0000
Message-ID: <172482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172482
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=e2fsprogs&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=e2fsprogs+in%3Apath&type=Code)

* [ ] [CVE-2022-1304](https://nvd.nist.gov/vuln/detail/CVE-2022-1304) CVSSv3=7.8 (nixos-21.11, nixos-unstable)

## CVE details

### CVE-2022-1304

An out-of-bounds read/write vulnerability was found in e2fsprogs 1.46.5. This issue leads to a segmentation fault and possibly arbitrary code execution via a specially crafted filesystem.

-----
Scanned versions: nixos-21.11: 3c5ae9be1f1; nixos-unstable: f419dc5763c.

Cc @edolstra

---
GitHub: https://github.com/NixOS/nixpkgs/issues/172482
