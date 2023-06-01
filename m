From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/30] Cinnamon 5.8
Date: Thu, 01 Jun 2023 11:02:46 +0000
Message-ID: <235371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235371
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Updates Cinnamon to 5.8, which is part of Linux Mint 21.2.

Some of the updates are split out to separate PRs: #234231, #235207, #235511, #236641, #237558, #237678

Duplicate PRs: closes #236582, closes #236138, closes #237303, closes #237309, closes #237689, closes #237700

###### Todo

- [x] Read the diffs and fix many hardcode absolute paths :upside_down_face: 
- [x] Wait for everything to get tagged
  - We specifically need new release for ~~muffin~~ (not regression I think) and nemo to fix some issues.
- [x] Investigate the story of xapp-gpu-offload-helper
  - ~~having some issues, asking upstream~~ [fixed](https://github.com/linuxmint/cinnamon/commit/fac5c5b04c6df3dda855070d3b8fde4002aae2c5) on upstream
  - Note that there is https://gitlab.gnome.org/GNOME/gtk/-/issues/5552
- [x] Investigate the story of touchegg and gestures
  - ~~We are [patching touchegg](https://github.com/JoseExposito/touchegg/pull/626/files) with `NotShowIn=X-Cinnamon` for now~~ dropped
  - We should give new cinnamon-session a try, which blocks it from startup
- [x] Misc testing

---
GitHub: https://github.com/NixOS/nixpkgs/pull/235371
base-commit: fe2991bd8812138c7330497930bfac60aafc901b
