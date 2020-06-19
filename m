From: "pwetzel" <pwetzel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [20.03] mwprocapture: 1.2.4054 -> 1.2.4177
Date: Fri, 19 Jun 2020 00:38:51 +0000
Message-ID: <91075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91075
X-GitHub-Login: pwetzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Version bump provides compatibility with Linux kernels in the 5.x series.

This is the 20.03 version of #91074. The package is broken as-is on 20.03 (doesn't even build), this allows it to build and work.

###### Things done
Tested driver and utilities with Pro Capture HDMI hardware.

- Built on platform(s)
   - [X] NixOS
- [X] Tested execution of all binary files (usually in `./result/bin/`)

- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/91075
base-commit: 07e29369a19d33383a19d995dc7feff1027564ee
