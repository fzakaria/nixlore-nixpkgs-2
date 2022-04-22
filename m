From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bobcat: 5.09.01 -> 5.10.01
Date: Fri, 22 Apr 2022 12:13:16 +0000
Message-ID: <169772.patch.9b8d6933591f@nixpkgs.nixlore.dev>
In-Reply-To: <169772@nixpkgs.nixlore.dev>
References: <169772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169772/commits/9b8d6933591f08f61a5c1c78e38199ceec0f0099
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/bobcat/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/bobcat/default.nix b/pkgs/development/libraries/bobcat/default.nix
index d0d0720f20ca..3047cf539ceb 100644
--- a/pkgs/development/libraries/bobcat/default.nix
+++ b/pkgs/development/libraries/bobcat/default.nix
@@ -4,10 +4,10 @@
 
 stdenv.mkDerivation rec {
   pname = "bobcat";
-  version = "5.09.01";
+  version = "5.10.01";
 
   src = fetchFromGitLab {
-    sha256 = "sha256-kaz15mNn/bq1HUknUJqXoLYxPRPX4w340sv9be0M+kQ=";
+    sha256 = "sha256-QhjUIaPSDAvOt0ZCzQWASpG+GJaTviosGDrzrckhuhs=";
     domain = "gitlab.com";
     rev = version;
     repo = "bobcat";
