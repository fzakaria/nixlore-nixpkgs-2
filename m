From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tree: set meta.mainProgram
Date: Fri, 06 Oct 2023 03:01:48 +0000
Message-ID: <259295.patch.f794c63ccdc4@nixpkgs.nixlore.dev>
In-Reply-To: <259295@nixpkgs.nixlore.dev>
References: <259295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259295/commits/f794c63ccdc4f994914b06abd6250ea44f418361
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/tree/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/system/tree/default.nix b/pkgs/tools/system/tree/default.nix
index 108edfb06308..cb52cbdccb38 100644
--- a/pkgs/tools/system/tree/default.nix
+++ b/pkgs/tools/system/tree/default.nix
@@ -47,5 +47,6 @@ stdenv.mkDerivation rec {
     '';
     platforms = platforms.all;
     maintainers = with maintainers; [ nickcao ];
+    mainProgram = "tree";
   };
 }
