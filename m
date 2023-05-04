From: "Patrizio Bekerle" <patrizio@bekerle.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qc: remove platforms
Date: Thu, 04 May 2023 13:35:45 +0000
Message-ID: <229901.patch.912dd6977ef3@nixpkgs.nixlore.dev>
In-Reply-To: <229901@nixpkgs.nixlore.dev>
References: <229901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229901/commits/912dd6977ef365518c7c092d980ac7160fbc6842
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/qc/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/tools/qc/default.nix b/pkgs/development/tools/qc/default.nix
index 4e9f35510829..14cdaf3ee355 100644
--- a/pkgs/development/tools/qc/default.nix
+++ b/pkgs/development/tools/qc/default.nix
@@ -35,6 +35,5 @@ buildGoModule rec {
     homepage = "https://github.com/qownnotes/qc";
     license = licenses.mit;
     maintainers = with maintainers; [ pbek totoroot ];
-    platforms = platforms.unix;
   };
 }
