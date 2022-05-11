From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 114: zlog-1.2.15: 1 advisory [7.5]
Date: Wed, 11 May 2022 09:40:34 +0000
Message-ID: <172529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172529
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=zlog&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=zlog+in%3Apath&type=Code)

* [x] [CVE-2021-43521](https://nvd.nist.gov/vuln/detail/CVE-2021-43521) CVSSv3=7.5 (nixos-21.11, nixos-unstable)

## CVE details

### CVE-2021-43521

A Buffer Overflow vulnerability exists in zlog 1.2.15 via zlog_conf_build_with_file in src/zlog/src/conf.c.

-----
Scanned versions: nixos-21.11: 3c5ae9be1f1; nixos-unstable: f419dc5763c.

Cc @matthiasbeyer

---
GitHub: https://github.com/NixOS/nixpkgs/issues/172529
