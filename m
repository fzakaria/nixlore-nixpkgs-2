From: "thyol" <thyol@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] muscle: add myself to maintainers
Date: Tue, 22 Nov 2022 19:16:44 +0000
Message-ID: <202395.patch.35d3a6fa79a1@nixpkgs.nixlore.dev>
In-Reply-To: <202395@nixpkgs.nixlore.dev>
References: <202395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202395/commits/35d3a6fa79a1a7bee909db00734392a0d657d817
X-GitHub-Login: thyol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/biology/muscle/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/biology/muscle/default.nix b/pkgs/applications/science/biology/muscle/default.nix
index 5d83358b0013..99d13d1ab895 100644
--- a/pkgs/applications/science/biology/muscle/default.nix
+++ b/pkgs/applications/science/biology/muscle/default.nix
@@ -22,6 +22,6 @@ stdenv.mkDerivation rec {
     description = "Multiple sequence alignment with top benchmark scores scalable to thousands of sequences";
     license     = licenses.gpl3Plus;
     homepage    = "https://www.drive5.com/muscle/";
-    maintainers = [ maintainers.unode ];
+    maintainers = with maintainers; [ unode thyol ];
   };
 }
