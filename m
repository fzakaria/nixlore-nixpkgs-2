From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] innertube
Date: Sat, 31 Dec 2022 22:20:48 +0000
Message-ID: <208550.patch.76b0f0f87fff@nixpkgs.nixlore.dev>
In-Reply-To: <208550@nixpkgs.nixlore.dev>
References: <208550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208550/commits/76b0f0f87fffc555406e433da42ed43e20182cfd
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/innertube/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/innertube/default.nix b/pkgs/development/python-modules/innertube/default.nix
index b8ec51bb1577..e2149d97f330 100644
--- a/pkgs/development/python-modules/innertube/default.nix
+++ b/pkgs/development/python-modules/innertube/default.nix
@@ -20,15 +20,12 @@ buildPythonPackage rec {
     httpx
   ];
 
-  checkInputs = [
-    pytestCheckHook
-  ];
+  doCheck = false;
 
   pythonImportsCheck = [
     "innertube"
   ];
 
-
   meta = with lib; {
     description = "Python client for Google's private InnerTube API";
     homepage = "https://github.com/tombulled/innertube";
