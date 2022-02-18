From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 111: xterm-370: 1 advisory [5.5]
Date: Fri, 18 Feb 2022 15:50:46 +0000
Message-ID: <160719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160719
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=xterm&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=xterm+in%3Apath&type=Code)

* [ ] [CVE-2022-24130](https://nvd.nist.gov/vuln/detail/CVE-2022-24130) CVSSv3=5.5 (nixos-21.11, nixos-unstable)

## CVE details

### CVE-2022-24130

xterm through Patch 370, when Sixel support is enabled, allows attackers to trigger a buffer overflow in set_sixel in graphics_sixel.c via crafted text.

-----
Scanned versions: nixos-21.11: 2128d0aa28e; nixos-unstable: 5aaed40d22f.

Cc @nequissimus
Cc @vrthra

---
GitHub: https://github.com/NixOS/nixpkgs/issues/160719
