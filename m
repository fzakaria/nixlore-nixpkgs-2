From: "urlordjames" <32751441+urlordjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] drogon: 1.7.3 -> 1.7.4
Date: Sun, 12 Dec 2021 18:51:57 +0000
Message-ID: <150462.patch.cb4da6be754d@nixpkgs.nixlore.dev>
In-Reply-To: <150462@nixpkgs.nixlore.dev>
References: <150462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150462/commits/cb4da6be754dd39ed9bd92f84bace3f72fb3e9b2
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f9610acae1d04179f178fe57d6f2cc758d75101f)
---
 pkgs/development/libraries/drogon/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/drogon/default.nix b/pkgs/development/libraries/drogon/default.nix
index 90bd4035ed6a..7258cb767e3f 100644
--- a/pkgs/development/libraries/drogon/default.nix
+++ b/pkgs/development/libraries/drogon/default.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation rec {
   pname = "drogon";
-  version = "1.7.3";
+  version = "1.7.4";
 
   src = fetchFromGitHub {
     owner = "drogonframework";
     repo = "drogon";
     rev = "v${version}";
-    sha256 = "0j7bnc6l5hbcf0l7pjzw82i9z1rbh57ni60wpa50q10gwbm4waxn";
+    sha256 = "02igryrv8782rwqb4w49frymlw9n7hv8fskqsw43rqly650vzakb";
     fetchSubmodules = true;
   };
 
