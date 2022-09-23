From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python310Packages.etils: 0.7.1 -> 0.8.0
Date: Fri, 23 Sep 2022 17:21:49 +0000
Message-ID: <192652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192652
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python310Packages.etils: 0.7.1 -> 0.8.0

Downstream packages:
* `python310Packages.dm-sonnet` => broken in master
* `python310Packages.distrax` => broken in master
  ![image](https://user-images.githubusercontent.com/5861043/192040570-d1b13aa9-155b-4e0b-80ea-84b855a222d9.png)
  * log of python310Packages.distrax at master: https://termbin.com/czlr
* `python310Packages.rlax` => depends on python310Packages.distrax
* `python310Packages.elegy` => ERROR: Package 'elegy' requires a different Python: 3.10.6<3.10,>=3.7'

Fixes #186690

---
GitHub: https://github.com/NixOS/nixpkgs/pull/192652
base-commit: ad0d2e3453c3b96f2209f637c16c8a1ffe6554e5
