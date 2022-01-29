From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Sat, 29 Jan 2022 03:36:56 +0000
Message-ID: <157227.patch.de2b4f1aec70@nixpkgs.nixlore.dev>
In-Reply-To: <157227@nixpkgs.nixlore.dev>
References: <157227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157227/commits/de2b4f1aec7034f30c79a4135a348ab5dfa80a6d
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/gocyclo/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/gocyclo/default.nix b/pkgs/development/tools/gocyclo/default.nix
index 9cdbf79103cb..096af41ba90d 100644
--- a/pkgs/development/tools/gocyclo/default.nix
+++ b/pkgs/development/tools/gocyclo/default.nix
@@ -2,6 +2,7 @@
 , lib
 , fetchFromGitHub
 }:
+
 buildGoModule rec {
   pname = "gocyclo";
   version = "0.4.0";
@@ -20,6 +21,5 @@ buildGoModule rec {
     homepage = "https://github.com/fzipp/gocyclo";
     license = licenses.bsd3;
     maintainers = with maintainers; [ kalbasit ];
-    platforms = platforms.linux ++ platforms.darwin;
   };
 }
