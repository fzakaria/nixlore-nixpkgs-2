From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update pkgs/tools/inputmethods/touchegg/default.nix
Date: Mon, 15 Mar 2021 09:42:54 +0000
Message-ID: <116393.patch.fc1f539222bb@nixpkgs.nixlore.dev>
In-Reply-To: <116393@nixpkgs.nixlore.dev>
References: <116393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116393/commits/fc1f539222bb30066664fe7507f376d8ed0b8bcf
X-GitHub-Login: Hvassaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/inputmethods/touchegg/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/inputmethods/touchegg/default.nix b/pkgs/tools/inputmethods/touchegg/default.nix
index 0d24b2b86f98..96b5f8bf7d81 100644
--- a/pkgs/tools/inputmethods/touchegg/default.nix
+++ b/pkgs/tools/inputmethods/touchegg/default.nix
@@ -7,7 +7,7 @@ stdenv.mkDerivation rec {
     owner = "JoseExposito";
     repo = pname;
     rev = version;
-    sha256 = "1v1sskyxmvbc6j4l31zbabiklfmy2pm77bn0z0baj1dl3wy7xcj2";
+    sha256 = "1adnqlb88yljwjybz0gsb948f7svyv01k2v5x2hhwgr0k85q8ic9";
   };
 
   PKG_CONFIG_SYSTEMD_SYSTEMDSYSTEMUNITDIR = "${placeholder "out"}/lib/systemd/system";
