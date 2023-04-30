From: "Kai Harries" <kai.harries@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lieer: remove myself from maintainers
Date: Sun, 30 Apr 2023 17:36:50 +0000
Message-ID: <229153.patch.fcc22971b9cc@nixpkgs.nixlore.dev>
In-Reply-To: <229153@nixpkgs.nixlore.dev>
References: <229153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229153/commits/fcc22971b9cc32a9e5a5d30d1aede17e4d7b69bc
X-GitHub-Login: KaiHa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am no longer a user of lieer and therefore no longer interested in
maintaining it.
---
 pkgs/applications/networking/lieer/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/lieer/default.nix b/pkgs/applications/networking/lieer/default.nix
index a9bf177128d5..51fc9c8e898c 100644
--- a/pkgs/applications/networking/lieer/default.nix
+++ b/pkgs/applications/networking/lieer/default.nix
@@ -34,6 +34,6 @@ python3Packages.buildPythonApplication rec {
     '';
     homepage = "https://lieer.gaute.vetsj.com/";
     license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ flokli kaiha ];
+    maintainers = with maintainers; [ flokli ];
   };
 }
