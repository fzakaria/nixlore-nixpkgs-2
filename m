From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.martian: init 1.4
Date: Thu, 02 Sep 2021 22:35:00 +0000
Message-ID: <136516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136516
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pythonPackages.martian: init 1.4

Review & merge `zc_buildout` (https://github.com/NixOS/nixpkgs/pull/136491) before this.

`martian` *tests are blocked* on `zc_recipe_testrunner` which is blocked on `zc.recipe.egg`.
My hopes of fixing tests here are gone. Unless you know a solution to `zc.recipe.egg` issue.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/136516
base-commit: 22fb1d38bfa9117151a3dd9b7a2c10888781982e
