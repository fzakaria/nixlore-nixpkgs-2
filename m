From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python310Packages.edalize: add changelog to meta
Date: Sat, 29 Apr 2023 18:01:06 +0000
Message-ID: <228959.patch.c30e201d0623@nixpkgs.nixlore.dev>
In-Reply-To: <228959@nixpkgs.nixlore.dev>
References: <228959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228959/commits/c30e201d06238b645056cbbac2ba8f10779ee209
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/edalize/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/edalize/default.nix b/pkgs/development/python-modules/edalize/default.nix
index 9621fe42caac..cbd93919b4c7 100644
--- a/pkgs/development/python-modules/edalize/default.nix
+++ b/pkgs/development/python-modules/edalize/default.nix
@@ -67,7 +67,8 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Abstraction library for interfacing EDA tools";
     homepage = "https://github.com/olofk/edalize";
+    changelog = "https://github.com/olofk/edalize/releases/tag/v${version}";
     license = licenses.bsd2;
-    maintainers = [ maintainers.astro ];
+    maintainers = with maintainers; [ astro ];
   };
 }
