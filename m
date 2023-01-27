From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.connexion: add changelog to meta
Date: Fri, 27 Jan 2023 10:05:00 +0000
Message-ID: <212934.patch.d7d5ac745410@nixpkgs.nixlore.dev>
In-Reply-To: <212934@nixpkgs.nixlore.dev>
References: <212934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212934/commits/d7d5ac7454107d4d3bc5cc7e75f2e233cff914a2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/connexion/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/connexion/default.nix b/pkgs/development/python-modules/connexion/default.nix
index 0ce30573aed5..d4eb668d73ed 100644
--- a/pkgs/development/python-modules/connexion/default.nix
+++ b/pkgs/development/python-modules/connexion/default.nix
@@ -70,6 +70,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Swagger/OpenAPI First framework on top of Flask";
     homepage = "https://github.com/spec-first/connexion";
+    changelog = "https://github.com/spec-first/connexion/releases/tag/${version}";
     license = licenses.asl20;
     maintainers = with maintainers; [ elohmeier ];
   };
