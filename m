From: "sebbel" <sebbel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] matomo, 4.3.1 -> 4.4.1
Date: Sun, 15 Aug 2021 06:45:47 +0000
Message-ID: <134111.patch.444e3030da5b@nixpkgs.nixlore.dev>
In-Reply-To: <134111@nixpkgs.nixlore.dev>
References: <134111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134111/commits/444e3030da5ba981ccd05194281a059005faf786
X-GitHub-Login: sebbel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/matomo/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/web-apps/matomo/default.nix b/pkgs/servers/web-apps/matomo/default.nix
index 9a0a1bed0c8c..7ee152955939 100644
--- a/pkgs/servers/web-apps/matomo/default.nix
+++ b/pkgs/servers/web-apps/matomo/default.nix
@@ -3,16 +3,16 @@
 let
   versions = {
     matomo = {
-      version = "4.3.1";
-      sha256 = "Ve4P1cVV/uZ59BcQaUZLTTOwpjX7veof9jR0l3Y9xOQ=";
+      version = "4.4.1";
+      sha256 = "0y8ljdj97znvd3hkkr7s6s9k8m93agw3z9cfw1azzaxgc46akfcl";
     };
 
     matomo-beta = {
-      version = "4.3.1";
+      version = "4.4.1";
       # `beta` examples: "b1", "rc1", null
       # TOOD when updating: use null if stable version is >= latest beta or release candidate
       beta = null;
-      sha256 = "Ve4P1cVV/uZ59BcQaUZLTTOwpjX7veof9jR0l3Y9xOQ=";
+      sha256 = "0y8ljdj97znvd3hkkr7s6s9k8m93agw3z9cfw1azzaxgc46akfcl";
     };
   };
   common = pname: { version, sha256, beta ? null }:
