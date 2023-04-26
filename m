From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python310Packages.mkdocs-swagger-ui-tag: update meta
Date: Wed, 26 Apr 2023 08:51:30 +0000
Message-ID: <228290.patch.71728de81480@nixpkgs.nixlore.dev>
In-Reply-To: <228290@nixpkgs.nixlore.dev>
References: <228290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228290/commits/71728de8148073bf37c9eb918618457cfe493644
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mkdocs-swagger-ui-tag/default.nix           | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/mkdocs-swagger-ui-tag/default.nix b/pkgs/development/python-modules/mkdocs-swagger-ui-tag/default.nix
index 5b94eb230cc4..31168c5370cf 100644
--- a/pkgs/development/python-modules/mkdocs-swagger-ui-tag/default.nix
+++ b/pkgs/development/python-modules/mkdocs-swagger-ui-tag/default.nix
@@ -23,8 +23,9 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "mkdocs_swagger_ui_tag" ];
 
   meta = with lib; {
-    description = "A MkDocs plugin supports for add Swagger UI in page.";
+    description = "A MkDocs plugin supports for add Swagger UI in page";
     homepage = "https://github.com/Blueswen/mkdocs-swagger-ui-tag";
+    changelog = "https://github.com/blueswen/mkdocs-swagger-ui-tag/blob/v${version}/CHANGELOG";
     license = licenses.mit;
     maintainers = with maintainers; [ snpschaaf ];
   };
