From: "laura" <laurailway@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] harsh: init at 0.8.28
Date: Sat, 26 Aug 2023 06:09:10 +0000
Message-ID: <251521.patch.5b8687c39cc1@nixpkgs.nixlore.dev>
In-Reply-To: <251521@nixpkgs.nixlore.dev>
References: <251521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251521/commits/5b8687c39cc140b6125ead6cad30167f37b0d776
X-GitHub-Login: LAURAilway
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/harsh/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/harsh/default.nix b/pkgs/applications/misc/harsh/default.nix
index 374a924c84c79..67bea9145b787 100644
--- a/pkgs/applications/misc/harsh/default.nix
+++ b/pkgs/applications/misc/harsh/default.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/wakatara/harsh";
     description = "CLI habit tracking for geeks";
     license = licenses.mit;
-    maintainers = with maintainers; [ LAURAilway ];
+    maintainers = with maintainers; [ ];
     platforms = platforms.linux;
     mainProgram = "harsh";
   };
