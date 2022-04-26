From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] tokodon: init at 22.11.2
Date: Tue, 26 Apr 2022 19:04:15 +0000
Message-ID: <170466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170466
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

nix builds some bash script that sets some environment variables before the application is `exec`d. The execution of the application itself then segfaults.

If I start the binary directly from the store it works.

Maybe someone with more KDE+nixpkgs knowledge can help me out here?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/170466
base-commit: 1d4151ed5b402e6e67140b859435c4d69d0b7652
