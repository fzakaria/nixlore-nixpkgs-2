From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 114: ffmpeg-4.4.1: 1 advisory [5.5]
Date: Wed, 11 May 2022 09:22:14 +0000
Message-ID: <172483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172483
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=ffmpeg&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=ffmpeg+in%3Apath&type=Code)

* [ ] [CVE-2022-1475](https://nvd.nist.gov/vuln/detail/CVE-2022-1475) CVSSv3=5.5 (nixos-21.11, nixos-unstable)

## CVE details

### CVE-2022-1475

An integer overflow vulnerability was found in FFmpeg 5.0.1 and in previous versions in g729_parse() in llibavcodec/g729_parser.c when processing a specially crafted file.

-----
Scanned versions: nixos-21.11: 3c5ae9be1f1; nixos-unstable: f419dc5763c.

Cc @codyopel

---
GitHub: https://github.com/NixOS/nixpkgs/issues/172483
