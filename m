From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] readline5, readline62: drop
Date: Sun, 20 Feb 2022 15:41:49 +0000
Message-ID: <161080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161080
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Both versions are not used by any packages and are affected by a security issue (#90956, #90957)

###### Things done
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage): there are none
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

nixpkgs-review:
```
2 packages removed:
readline (†5.2) readline (†6.2)
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/161080
base-commit: 2ef5ee60979d79a55819f0ad1eb2a25478749888
