From: "Damien Cassou" <damien@cassou.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] offlineimap: Add meta.mainProgram
Date: Wed, 09 Aug 2023 19:03:53 +0000
Message-ID: <248175.patch.6c4044630c97@nixpkgs.nixlore.dev>
In-Reply-To: <248175@nixpkgs.nixlore.dev>
References: <248175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248175/commits/6c4044630c9705833d0087d22c19bc18b2f3d09a
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/offlineimap/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/networking/offlineimap/default.nix b/pkgs/tools/networking/offlineimap/default.nix
index aa9c588e2531..1f7335a58e35 100644
--- a/pkgs/tools/networking/offlineimap/default.nix
+++ b/pkgs/tools/networking/offlineimap/default.nix
@@ -63,5 +63,6 @@ python3.pkgs.buildPythonApplication rec {
     homepage = "http://offlineimap.org";
     license = licenses.gpl2Plus;
     maintainers = with maintainers; [ endocrimes ];
+    mainProgram = "offlineimap";
   };
 }
