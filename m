From: "Dmitry Marakasov" <amdmi3@amdmi3.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pactorio: fix typo in description
Date: Fri, 03 Sep 2021 14:28:59 +0000
Message-ID: <136593.patch.db5b963eb0d9@nixpkgs.nixlore.dev>
In-Reply-To: <136593@nixpkgs.nixlore.dev>
References: <136593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136593/commits/db5b963eb0d9e07ca049b177f851a1b92b0239dd
X-GitHub-Login: AMDmi3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/pactorio/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/pactorio/default.nix b/pkgs/development/tools/pactorio/default.nix
index 3790440f1b8b..63c3c10ca36d 100644
--- a/pkgs/development/tools/pactorio/default.nix
+++ b/pkgs/development/tools/pactorio/default.nix
@@ -25,7 +25,7 @@ rustPlatform.buildRustPackage rec {
   GEN_COMPLETIONS = "1";
 
   meta = with lib; {
-    description = "Mod package for factorio";
+    description = "Mod packager for factorio";
     homepage = "https://github.com/figsoda/pactorio";
     changelog = "https://github.com/figsoda/pactorio/blob/v${version}/CHANGELOG.md";
     license = licenses.mpl20;
