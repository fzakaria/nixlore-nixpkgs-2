From: "Mihalis Rasoulis" <rassmike@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] Update licence
Date: Sat, 20 Mar 2021 01:08:32 +0000
Message-ID: <117000.patch.390c439443fe@nixpkgs.nixlore.dev>
In-Reply-To: <117000@nixpkgs.nixlore.dev>
References: <117000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117000/commits/390c439443fe71734c7693191d92a3387cc21870
X-GitHub-Login: rassmike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/passage/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/passage/default.nix b/pkgs/tools/security/passage/default.nix
index 532ebfe67376..6df9af667fc8 100644
--- a/pkgs/tools/security/passage/default.nix
+++ b/pkgs/tools/security/passage/default.nix
@@ -37,7 +37,7 @@ rustPlatform.buildRustPackage rec {
   meta = with lib; {
     description = "passage is a password store utilizing the age encryption library";
     homepage = "https://sr.ht/~gpanders/passage";
-    license = licenses.gpl2Plus;
+    license = licenses.gpl2;
     maintainers = with maintainers; [ rassmike ];
   };
 }
