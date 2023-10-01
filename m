From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] awscli: add anthonyroussel to maintainers
Date: Sun, 01 Oct 2023 12:12:51 +0000
Message-ID: <258389.patch.c3688d9bb6b3@nixpkgs.nixlore.dev>
In-Reply-To: <258389@nixpkgs.nixlore.dev>
References: <258389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258389/commits/c3688d9bb6b3ff2e43c4384bb06221af01e0b39e
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/awscli/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/admin/awscli/default.nix b/pkgs/tools/admin/awscli/default.nix
index 4ba7fb00cabf..e30546e007c5 100644
--- a/pkgs/tools/admin/awscli/default.nix
+++ b/pkgs/tools/admin/awscli/default.nix
@@ -58,6 +58,6 @@ python3.pkgs.buildPythonApplication rec {
     description = "Unified tool to manage your AWS services";
     license = licenses.asl20;
     mainProgram = "aws";
-    maintainers = with maintainers; [ ];
+    maintainers = with maintainers; [ anthonyroussel ];
   };
 }
