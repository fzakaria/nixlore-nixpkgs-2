From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] regenkfs: add meta.mainProgram
Date: Fri, 08 Oct 2021 08:08:57 +0000
Message-ID: <140951.patch.40c8d56f4032@nixpkgs.nixlore.dev>
In-Reply-To: <140951@nixpkgs.nixlore.dev>
References: <140951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140951/commits/40c8d56f4032f807673ead87e7c66fa9cf063d60
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/knightos/regenkfs/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/knightos/regenkfs/default.nix b/pkgs/development/tools/knightos/regenkfs/default.nix
index 1e8b992dfe09..8b80368cdaa8 100644
--- a/pkgs/development/tools/knightos/regenkfs/default.nix
+++ b/pkgs/development/tools/knightos/regenkfs/default.nix
@@ -19,5 +19,6 @@ rustPlatform.buildRustPackage {
     homepage = "https://github.com/siraben/regenkfs";
     license = licenses.mit;
     maintainers = with maintainers; [ siraben ];
+    mainProgram = "regenkfs";
   };
 }
