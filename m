From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ngspice: 37 -> 38, maintain, build tweaks
Date: Fri, 04 Nov 2022 18:07:57 +0000
Message-ID: <199545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199545
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes an issue with finding `glibcLocales`, updates the version, and also enables openmp support for multithreaded models where appropriate. Tested with a simple dual RC ladder circuit and using the X11 plotting window.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
- [x] Tested, as applicable
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/199545
base-commit: 7744e47b09f1fd6f65f0ed3b9f4bb321922ae424
