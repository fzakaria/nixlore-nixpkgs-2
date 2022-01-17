From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 110: qtsvg-5.12.10: 1 advisory [5.5]
Date: Mon, 17 Jan 2022 10:28:39 +0000
Message-ID: <155348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155348
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=qtsvg&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=qtsvg+in%3Apath&type=Code)

* [ ] [CVE-2021-45930](https://nvd.nist.gov/vuln/detail/CVE-2021-45930) CVSSv3=5.5 (nixos-21.11, nixos-unstable)

## CVE details

### CVE-2021-45930

Qt SVG in Qt 5.0.0 through 5.15.2 and 6.0.0 through 6.2.1 has an out-of-bounds write in QtPrivate::QCommonArrayOps<QPainterPath::Element>::growAppend (called from QPainterPath::addPath and QPathClipper::intersect).

-----
Scanned versions: nixos-21.11: 3ddd960a3b5; nixos-unstable: 5aaed40d22f.

Cc @bkchr
Cc @periklis
Cc @qknight
Cc @ttuegel

---
GitHub: https://github.com/NixOS/nixpkgs/issues/155348
