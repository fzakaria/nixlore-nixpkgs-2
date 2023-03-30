From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cypress: Remove test
Date: Thu, 30 Mar 2023 11:50:15 +0000
Message-ID: <223903.patch.479b38649ac0@nixpkgs.nixlore.dev>
In-Reply-To: <223903@nixpkgs.nixlore.dev>
References: <223903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223903/commits/479b38649ac031de89b162f4caa31ac5754be19d
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cypress-example-kitchensink/README.md     |    24 -
 .../cypress-example-kitchensink.nix           |    17 -
 .../cypress-example-kitchensink/default.nix   |    59 -
 .../cypress-example-kitchensink/node-env.nix  |   598 -
 .../node-packages.nix                         | 10323 ----------------
 .../cypress-example-kitchensink/regen-nix     |    21 -
 .../cypress-example-kitchensink/regen-nix.nix |     8 -
 .../cypress-example-kitchensink/src.nix       |     6 -
 pkgs/development/web/cypress/default.nix      |     7 +-
 9 files changed, 6 insertions(+), 11057 deletions(-)
 delete mode 100644 pkgs/development/web/cypress/cypress-example-kitchensink/README.md
 delete mode 100644 pkgs/development/web/cypress/cypress-example-kitchensink/cypress-example-kitchensink.nix
 delete mode 100644 pkgs/development/web/cypress/cypress-example-kitchensink/default.nix
 delete mode 100644 pkgs/development/web/cypress/cypress-example-kitchensink/node-env.nix
 delete mode 100644 pkgs/development/web/cypress/cypress-example-kitchensink/node-packages.nix
 delete mode 100755 pkgs/development/web/cypress/cypress-example-kitchensink/regen-nix
 delete mode 100644 pkgs/development/web/cypress/cypress-example-kitchensink/regen-nix.nix
 delete mode 100644 pkgs/development/web/cypress/cypress-example-kitchensink/src.nix

[nixlore: this patch is 424166 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/web/cypress/cypress-example-kitchensink/README.md b/pkgs/development/web/cypress/cypress-example-kitchensink/README.md
diff --git a/pkgs/development/web/cypress/cypress-example-kitchensink/cypress-example-kitchensink.nix b/pkgs/development/web/cypress/cypress-example-kitchensink/cypress-example-kitchensink.nix
diff --git a/pkgs/development/web/cypress/cypress-example-kitchensink/default.nix b/pkgs/development/web/cypress/cypress-example-kitchensink/default.nix
diff --git a/pkgs/development/web/cypress/cypress-example-kitchensink/node-env.nix b/pkgs/development/web/cypress/cypress-example-kitchensink/node-env.nix
diff --git a/pkgs/development/web/cypress/cypress-example-kitchensink/node-packages.nix b/pkgs/development/web/cypress/cypress-example-kitchensink/node-packages.nix
diff --git a/pkgs/development/web/cypress/cypress-example-kitchensink/regen-nix b/pkgs/development/web/cypress/cypress-example-kitchensink/regen-nix
diff --git a/pkgs/development/web/cypress/cypress-example-kitchensink/regen-nix.nix b/pkgs/development/web/cypress/cypress-example-kitchensink/regen-nix.nix
diff --git a/pkgs/development/web/cypress/cypress-example-kitchensink/src.nix b/pkgs/development/web/cypress/cypress-example-kitchensink/src.nix
diff --git a/pkgs/development/web/cypress/default.nix b/pkgs/development/web/cypress/default.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/479b38649ac031de89b162f4caa31ac5754be19d.patch
