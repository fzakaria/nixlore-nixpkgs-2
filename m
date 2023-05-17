From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.django-context-decorator: 1.5.0 -> 1.6.0
Date: Wed, 17 May 2023 10:51:59 +0000
Message-ID: <232399.patch.6119afdc428b@nixpkgs.nixlore.dev>
In-Reply-To: <232399@nixpkgs.nixlore.dev>
References: <232399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232399/commits/6119afdc428b1c9a2e0a6d6076fe6ea1f1e989ca
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/rixx/django-context-decorator/compare/v1.5.0...v1.6.0
---
 .../python-modules/django-context-decorator/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-context-decorator/default.nix b/pkgs/development/python-modules/django-context-decorator/default.nix
index 44d96fa9ad33..a23f5c874a76 100644
--- a/pkgs/development/python-modules/django-context-decorator/default.nix
+++ b/pkgs/development/python-modules/django-context-decorator/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage rec {
   pname = "django-context-decorator";
-  version = "1.5.0";
+  version = "1.6.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "rixx";
     repo = "django-context-decorator";
     rev = "v${version}";
-    hash = "sha256-wgVZadI+4gK9snLfy/9FgFJJHqMyxndcxXwqIkMH29k=";
+    hash = "sha256-/FDGWGC1Pdu+RLyazDNZv+CMf5vscXprLdN8ELjUFNo=";
   };
 
   pythonImportsCheck = [
