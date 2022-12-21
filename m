From: "Tobias Happ" <tobias.happ@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dependency-injector: 4.40.0 -> 4.41.0
Date: Wed, 21 Dec 2022 22:52:30 +0000
Message-ID: <207168.patch.a389d498603d@nixpkgs.nixlore.dev>
In-Reply-To: <207168@nixpkgs.nixlore.dev>
References: <207168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207168/commits/a389d498603d46f5aeedda8bcb1df0e532d506ac
X-GitHub-Login: Gerschtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dependency-injector/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dependency-injector/default.nix b/pkgs/development/python-modules/dependency-injector/default.nix
index 98acaaba4094..a4dfd60c921d 100644
--- a/pkgs/development/python-modules/dependency-injector/default.nix
+++ b/pkgs/development/python-modules/dependency-injector/default.nix
@@ -18,7 +18,7 @@
 
 buildPythonPackage rec {
   pname = "dependency-injector";
-  version = "4.40.0";
+  version = "4.41.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -27,7 +27,7 @@ buildPythonPackage rec {
     owner = "ets-labs";
     repo = "python-dependency-injector";
     rev = version;
-    hash = "sha256-lcgPFdAgLmv7ILL2VVfqtGSw96aUfPv9oiOhksRtF3k=";
+    hash = "sha256-U3U/L8UuYrfpm4KwVNmViTbam7QdZd2vp1p+ENtOJlw=";
   };
 
   propagatedBuildInputs = [
