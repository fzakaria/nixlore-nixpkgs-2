From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos: fix installer profile
Date: Sun, 06 Jun 2021 22:28:22 +0000
Message-ID: <126016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126016
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fix the assertion error introduced by https://github.com/NixOS/nixpkgs/pull/125288, hopefully without causing more trouble.

###### Things done

- [x] Tested via `installer.simple nixos-generate-config`
- [x] Tested on real hardware
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

cc: @dasJ

---
GitHub: https://github.com/NixOS/nixpkgs/pull/126016
base-commit: ffb7cfcfad15e3bff9d05336767e59ee6ee24cb6
