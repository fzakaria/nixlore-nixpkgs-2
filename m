From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python310Packages.wxPython: mark broken
Date: Sat, 01 Oct 2022 01:41:20 +0000
Message-ID: <193811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193811
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python310Packages.wxPython: mark broken

* $ nix build .#python310Packages.wxPython_4_0
  ![image](https://user-images.githubusercontent.com/5861043/193377991-a41faca6-a838-4d53-b8b0-1fea4ee40a56.png)
  logs: https://termbin.com/d0xy

* $ nix build .#python310Packages.wxPython_4_1
  ![image](https://user-images.githubusercontent.com/5861043/193378011-cdbb08e7-6f37-4340-9137-c1a9e231833b.png)
  logs: https://termbin.com/1er04

**Packages should be marked broken while are broken to avoid false positives in upstream builds.**

Notice:
1. Anyone fixing it can remove the broken mark.
2. There is no gain from delaying marking broken a **known to be broken** package.

ping @tfmoraes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/193811
base-commit: 0304268c369e711d79ed34b9171e68d2bf8a93c7
