From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.django-scopes: 1.2.0.post1 -> 2.0.0
Date: Sun, 11 Jun 2023 20:25:35 +0000
Message-ID: <237250.patch.ee177f5de3b9@nixpkgs.nixlore.dev>
In-Reply-To: <237250@nixpkgs.nixlore.dev>
References: <237250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237250/commits/ee177f5de3b9bca9f0cf4b1462493f1c8281986e
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/raphaelm/django-scopes/compare/0b93cdb6a8335cb02a8ea7296511358ba841d137...2.0.0
---
 pkgs/development/python-modules/django-scopes/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/django-scopes/default.nix b/pkgs/development/python-modules/django-scopes/default.nix
index 0f8c449e5985..5f3fdecc64ba 100644
--- a/pkgs/development/python-modules/django-scopes/default.nix
+++ b/pkgs/development/python-modules/django-scopes/default.nix
@@ -8,14 +8,13 @@
 
 buildPythonPackage rec {
   pname = "django-scopes";
-  version = "1.2.0.post1";
+  version = "2.0.0";
 
   src = fetchFromGitHub {
     owner = "raphaelm";
     repo = "django-scopes";
-    # No 1.2.0.post1 tag, see https://github.com/raphaelm/django-scopes/issues/27
-    rev = "0b93cdb6a8335cb02a8ea7296511358ba841d137";
-    hash = "sha256-djptJRkW1pfVbxhhs58fJA4d8dKZuvYRy01Aa3Btr+k=";
+    rev = "refs/tags/${version}";
+    hash = "sha256-CtToztLVvSb91pMpPNL8RysQJzlRkeXuQbpvbkX3jfM=";
   };
 
   propagatedBuildInputs = [
