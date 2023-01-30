From: "Stefan Tatschner" <stefan@rumpelsepp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] oscclip: Add rumpelsepp as maintainer
Date: Mon, 30 Jan 2023 10:55:10 +0000
Message-ID: <213552.patch.3b0010dd1e87@nixpkgs.nixlore.dev>
In-Reply-To: <213552@nixpkgs.nixlore.dev>
References: <213552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213552/commits/3b0010dd1e873544d9ff7793dd340ff4dfdbe927
X-GitHub-Login: xanderio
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
