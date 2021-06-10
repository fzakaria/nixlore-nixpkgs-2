From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ocamlPackages.camlbz2: init 0.7.0
Date: Thu, 10 Jun 2021 10:57:54 +0000
Message-ID: <126469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126469
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ocamlPackages.camlbz2: init 0.7.0

This library is a dependency of `dose3` (which is an Esy dependency).

As dose3 does not exist yet, I have commented this test:
passthru.tests = { inherit dose3; };

---
GitHub: https://github.com/NixOS/nixpkgs/pull/126469
base-commit: 9a58127bda8e989e283921a9764abba8e5f47590
