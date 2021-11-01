From: "tdemin" <tdemin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] shadowsocks-rust: 1.10.7 -> 1.11.2
Date: Mon, 01 Nov 2021 05:27:48 +0000
Message-ID: <144073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144073
X-GitHub-Login: tdemin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

[New version](https://github.com/shadowsocks/shadowsocks-rust/releases/tag/v1.11.2). Upstream added a few more tests which connect to `www.example.com:80` and won't work without network connection. Also this now successfully builds on `aarch64`.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/144073
base-commit: 509d236edf0056d05547c776140fe7cfcf2305bd
