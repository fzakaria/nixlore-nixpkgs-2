From: "hdhog" <hdhog@hdhog.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] short description
Date: Sat, 07 Aug 2021 12:11:35 +0000
Message-ID: <133012.patch.bc59236cb1a6@nixpkgs.nixlore.dev>
In-Reply-To: <133012@nixpkgs.nixlore.dev>
References: <133012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133012/commits/bc59236cb1a6af05265d85fc0b2b54aeba11b51b
X-GitHub-Login: hdhog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/battop/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/system/battop/default.nix b/pkgs/tools/system/battop/default.nix
index f2ded0829ab3..e28789b835ec 100644
--- a/pkgs/tools/system/battop/default.nix
+++ b/pkgs/tools/system/battop/default.nix
@@ -17,7 +17,7 @@ rustPlatform.buildRustPackage rec {
   cargoSha256 = "0ipmnrn6lmf6rqzsqmaxzy9lblrxyrxzkji968356nxxmwzfbfvh";
 
   meta = with lib; {
-    description = "battop is an interactive viewer, similar to top, htop and other *top utilities, but about the batteries installed in your notebook.";
+    description = "is an interactive battery viewer";
     homepage = "https://github.com/svartalf/rust-battop";
     license = licenses.asl20;
     maintainers = with maintainers; [ hdhog ];
