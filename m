From: "Joshua Fern" <JoshuaFern@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] more small tweaks and terrible commit titles
Date: Fri, 31 Dec 2021 13:45:24 +0000
Message-ID: <152936.patch.41466d50c6c4@nixpkgs.nixlore.dev>
In-Reply-To: <152936@nixpkgs.nixlore.dev>
References: <152936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152936/commits/41466d50c6c46201080e7a5d927e4697613fea2e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/misc/emulators/citra/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/emulators/citra/default.nix b/pkgs/misc/emulators/citra/default.nix
index 302af6e5a5d3..e2bf43f8ee5d 100644
--- a/pkgs/misc/emulators/citra/default.nix
+++ b/pkgs/misc/emulators/citra/default.nix
@@ -1,4 +1,4 @@
-{ branch ? "nightly", libsForQt5, fetchFromGitHub }:
+{ branch, libsForQt5, fetchFromGitHub }:
 {
   nightly = libsForQt5.callPackage ./base.nix rec {
     pname = "citra-${branch}";
