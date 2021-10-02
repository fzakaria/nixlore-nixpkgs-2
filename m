From: "Edmund Wu" <fangkazuto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] vscode-extensions.ms-python.python: 2021.5.829140558 -> 2021.9.1246542782
Date: Sat, 02 Oct 2021 22:26:09 +0000
Message-ID: <140326.patch.1f71485cf2e4@nixpkgs.nixlore.dev>
In-Reply-To: <140326@nixpkgs.nixlore.dev>
References: <140326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140326/commits/1f71485cf2e47c5fa39a11a84a8fc5354ea3f258
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vscode-extensions/python/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/vscode-extensions/python/default.nix b/pkgs/misc/vscode-extensions/python/default.nix
index 4a03c46dce4a..dc6ad5b680d4 100644
--- a/pkgs/misc/vscode-extensions/python/default.nix
+++ b/pkgs/misc/vscode-extensions/python/default.nix
@@ -59,13 +59,13 @@ in vscode-utils.buildVscodeMarketplaceExtension rec {
   mktplcRef = {
     name = "python";
     publisher = "ms-python";
-    version = "2021.5.829140558";
+    version = "2021.9.1246542782";
   };
 
   vsix = fetchurl {
     name = "${mktplcRef.publisher}-${mktplcRef.name}.zip";
     url = "https://github.com/microsoft/vscode-python/releases/download/${mktplcRef.version}/ms-python-release.vsix";
-    sha256 = "0y2HN4WGYUUXBfqp8Xb4oaA0hbLZmE3kDUXMBAOjvPQ=";
+    sha256 = "sha256-AkwvslTEuqMDBcjReUtcAi1bnobH0SajmWwlcoCQu4A=";
   };
 
   buildInputs = [
