From: "IceDBorn" <github.envenomed@dralias.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Format description based on contribution rules
Date: Mon, 26 Sep 2022 17:12:19 +0000
Message-ID: <193062.patch.b1455145045c@nixpkgs.nixlore.dev>
In-Reply-To: <193062@nixpkgs.nixlore.dev>
References: <193062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193062/commits/b1455145045c3375bcb27298acaf8daf4f539b62
X-GitHub-Login: IceDBorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/protonup-ng/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/protonup-ng/default.nix b/pkgs/development/python-modules/protonup-ng/default.nix
index f8a61362ca51..c92e35557ba8 100644
--- a/pkgs/development/python-modules/protonup-ng/default.nix
+++ b/pkgs/development/python-modules/protonup-ng/default.nix
@@ -22,7 +22,7 @@ buildPythonPackage rec {
 
   meta = with lib; {
     homepage = "https://github.com/cloudishBenne/protonup-ng";
-    description = "ProtonUp-ng: CLI program and API to automate the installation and update of GloriousEggroll's Proton-GE";
+    description = "CLI program and API to automate the installation and update of GloriousEggroll's Proton-GE";
     license = licenses.gpl3Only;
     maintainers = with maintainers; [ icedborn ];
   };
