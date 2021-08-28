From: "Diep Pham" <me@favadi.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dcmtk: support darwin platform
Date: Sat, 28 Aug 2021 04:09:08 +0000
Message-ID: <136005.patch.604ad25af49a@nixpkgs.nixlore.dev>
In-Reply-To: <136005@nixpkgs.nixlore.dev>
References: <136005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136005/commits/604ad25af49ac679bb28419b35237dcba46bb6d9
X-GitHub-Login: favadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/medicine/dcmtk/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/medicine/dcmtk/default.nix b/pkgs/applications/science/medicine/dcmtk/default.nix
index 8a06260ebc71..b6a9c161638a 100644
--- a/pkgs/applications/science/medicine/dcmtk/default.nix
+++ b/pkgs/applications/science/medicine/dcmtk/default.nix
@@ -26,6 +26,6 @@ stdenv.mkDerivation rec {
     homepage = "https://dicom.offis.de/dcmtk";
     license = licenses.bsd3;
     maintainers = with maintainers; [ iimog ];
-    platforms = platforms.linux;
+    platforms = with platforms; linux ++ darwin;
   };
 }
