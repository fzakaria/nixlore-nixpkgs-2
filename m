From: "Harsh Shandilya" <me@msfjarvis.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] flock: add msfjarvis to maintainers
Date: Thu, 20 Apr 2023 08:35:56 +0000
Message-ID: <227221.patch.4ff68cd6fdb0@nixpkgs.nixlore.dev>
In-Reply-To: <227221@nixpkgs.nixlore.dev>
References: <227221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227221/commits/4ff68cd6fdb0f38f95d07fe6344f64828f4dcc1b
X-GitHub-Login: msfjarvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/flock/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/flock/default.nix b/pkgs/development/tools/flock/default.nix
index 71ba58eedf9a..c9c71a9f8592 100644
--- a/pkgs/development/tools/flock/default.nix
+++ b/pkgs/development/tools/flock/default.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "Cross-platform version of flock(1)";
-    maintainers = [ maintainers.matthewbauer ];
+    maintainers = with maintainers; [ matthewbauer msfjarvis ];
     platforms = platforms.all;
     license = licenses.isc;
   };
