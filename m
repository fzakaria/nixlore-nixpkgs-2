From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cmocka: enable tests and set broken for static
Date: Mon, 30 Jan 2023 18:47:42 +0000
Message-ID: <213624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213624
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cmocka
  - enable tests
  - set broken for static
  - add static flag (according to upstream's `DefineOptions.cmake`)
  - cleanup

Note: Static solution will be tracked at issue #213623


Sadly will have to restart PR because of that old/known problem when changing from master to staging... Yeah.. :(

---
GitHub: https://github.com/NixOS/nixpkgs/pull/213624
base-commit: 56b467d46724de70809859569dcc8a84f45d5ce5
