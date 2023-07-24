From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/42] pkgs/README.md: Remove some mediocre duplicated sentences
Date: Mon, 24 Jul 2023 21:20:29 +0000
Message-ID: <245243.patch.aafc9aee3854@nixpkgs.nixlore.dev>
In-Reply-To: <245243@nixpkgs.nixlore.dev>
References: <245243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245243/commits/aafc9aee385423a10d2ae56ddf8a807c37fbd5d1
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also mainly covered in the section below
---
 pkgs/README.md | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/README.md b/pkgs/README.md
index 2f8ad026484a..4e0cc83ff919 100644
--- a/pkgs/README.md
+++ b/pkgs/README.md
@@ -545,15 +545,6 @@ This is how the pull request looks like in this case: [https://github.com/NixOS/
 
 ## Package tests
 
-- update pkg
-  - `nix-env -iA pkg-attribute-name -f <path to your local nixpkgs folder>`
-- add pkg
-  - Make sure it’s in `pkgs/top-level/all-packages.nix`
-  - `nix-env -iA pkg-attribute-name -f <path to your local nixpkgs folder>`
-- _If you don’t want to install pkg in you profile_.
-  - `nix-build -A pkg-attribute-name <path to your local nixpkgs folder>` and check results in the folder `result`. It will appear in the same directory where you did `nix-build`.
-- If you installed your package with `nix-env`, you can run `nix-env -e pkg-name` where `pkg-name` is as reported by `nix-env -q` to uninstall it from your system.
-
 To run the main types of tests locally:
 
 - Run package-internal tests with `nix-build --attr pkgs.PACKAGE.passthru.tests`
