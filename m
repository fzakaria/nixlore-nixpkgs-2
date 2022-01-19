From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] flake.nix: expose forAllSystems
Date: Wed, 19 Jan 2022 19:35:31 +0000
Message-ID: <155709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155709
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`forAllSystems` is a handy little function. It'd save me pulling in flake-utils just for the `eachDefaultSystem` function

Any thoughts? It is a quite short and sweet function people could just copy past if we're against adding extra flake "lib" stuff

cc: @edolstra @zimbatm @roberth

---
GitHub: https://github.com/NixOS/nixpkgs/pull/155709
base-commit: a0a13138c8ba3a0b014c18eb7a145258cf43f405
