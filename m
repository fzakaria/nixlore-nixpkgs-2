From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 114: giflib-5.2.1: 1 advisory [8.8]
Date: Wed, 11 May 2022 09:23:45 +0000
Message-ID: <172487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172487
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=giflib&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=giflib+in%3Apath&type=Code)

* [ ] [CVE-2022-28506](https://nvd.nist.gov/vuln/detail/CVE-2022-28506) CVSSv3=8.8 (nixos-21.11, nixos-unstable)

## CVE details

### CVE-2022-28506

There is a heap-buffer-overflow in GIFLIB 5.2.1 function DumpScreen2RGB() in gif2rgb.c:298:45.

-----
Scanned versions: nixos-21.11: 3c5ae9be1f1; nixos-unstable: f419dc5763c.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/172487
