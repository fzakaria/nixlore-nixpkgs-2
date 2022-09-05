From: "cafkafk" <christina@cafkafk.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] kjv: add cafkafk as maintainer
Date: Mon, 05 Sep 2022 15:30:18 +0000
Message-ID: <189873.patch.4052994ad8f4@nixpkgs.nixlore.dev>
In-Reply-To: <189873@nixpkgs.nixlore.dev>
References: <189873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189873/commits/4052994ad8f43f095f8756fffac4b439e9cca714
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/kjv/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/kjv/default.nix b/pkgs/applications/misc/kjv/default.nix
index ee599fd3b6cc..dca694bf2979 100644
--- a/pkgs/applications/misc/kjv/default.nix
+++ b/pkgs/applications/misc/kjv/default.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation {
     description = "The Bible, King James Version";
     homepage = "https://github.com/bontibon/kjv";
     license = licenses.unlicense;
-    maintainers = with maintainers; [ jtobin ];
+    maintainers = with maintainers; [ jtobin cafkafk ];
     mainProgram = "kjv";
   };
 }
