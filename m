From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] console: remove console.extraTTYs option
Date: Thu, 17 Dec 2020 20:28:51 +0000
Message-ID: <107118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107118
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Fix issue  #88085

###### Things done

- [x] Tested using `nix-build -E '(import ./nixos { configuration = { console.extraTTYs = []; }; }).vm'`
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/107118
base-commit: 39c5d116a2967c2121725050bd63bc42505eb62c
