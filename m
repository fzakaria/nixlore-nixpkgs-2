From: "Stefan Tatschner" <stefan@rumpelsepp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oscclip: Add rumpelsepp as maintainer
Date: Sun, 29 Jan 2023 11:30:15 +0000
Message-ID: <213349.patch.3f8d52bf1e10@nixpkgs.nixlore.dev>
In-Reply-To: <213349@nixpkgs.nixlore.dev>
References: <213349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213349/commits/3f8d52bf1e102a22382c4354bb49c9ee5077d682
X-GitHub-Login: rumpelsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/oscclip/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/oscclip/default.nix b/pkgs/tools/misc/oscclip/default.nix
index a22490633d8f..ea715fe934ec 100644
--- a/pkgs/tools/misc/oscclip/default.nix
+++ b/pkgs/tools/misc/oscclip/default.nix
@@ -29,6 +29,6 @@ python3Packages.buildPythonApplication rec {
     homepage = "https://github.com/rumpelsepp/oscclip";
 
     license = licenses.gpl3Only;
-    maintainers = [ maintainers.traxys ];
+    maintainers = with maintainers; [ rumpelsepp traxys ];
   };
 }
