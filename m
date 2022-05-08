From: "Alex Eyre" <alexeeyre@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] scli: change maintainer @alex-eyre to @alexeyre
Date: Sun, 08 May 2022 08:01:37 +0000
Message-ID: <172039.patch.08085640ee10@nixpkgs.nixlore.dev>
In-Reply-To: <172039@nixpkgs.nixlore.dev>
References: <172039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172039/commits/08085640ee1094bb5fa18b0e962ae64c8f6cc1d8
X-GitHub-Login: ahldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/scli/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/scli/default.nix b/pkgs/applications/misc/scli/default.nix
index 6a32b395be9d..9729301f6e74 100644
--- a/pkgs/applications/misc/scli/default.nix
+++ b/pkgs/applications/misc/scli/default.nix
@@ -47,6 +47,6 @@ python3.pkgs.buildPythonApplication rec {
     description = "Simple terminal user interface for Signal";
     homepage = "https://github.com/isamert/scli";
     license = licenses.gpl3Only;
-    maintainers = with maintainers; [ alex-eyre ];
+    maintainers = with maintainers; [ alexeyre ];
   };
 }
