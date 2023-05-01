From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.django-model-utils: 4.2.0 -> 4.3.1
Date: Mon, 01 May 2023 12:54:52 +0000
Message-ID: <229283.patch.9fb69343d1f5@nixpkgs.nixlore.dev>
In-Reply-To: <229283@nixpkgs.nixlore.dev>
References: <229283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229283/commits/9fb69343d1f53fe9cee86ba139eea072dd1f1a3f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jazzband/django-model-utils/compare/4.2.0...4.3.1
---
 .../development/python-modules/django-model-utils/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-model-utils/default.nix b/pkgs/development/python-modules/django-model-utils/default.nix
index ef41805b6e1d..255f95ceda67 100644
--- a/pkgs/development/python-modules/django-model-utils/default.nix
+++ b/pkgs/development/python-modules/django-model-utils/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "django-model-utils";
-  version = "4.2.0";
+  version = "4.3.1";
   disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "jazzband";
     repo = "django-model-utils";
     rev = version;
-    hash = "sha256-TLqvpP/ZaGGFdqnN+UHbhXv1K1YVYTYBkCiWCjYrFh8=";
+    hash = "sha256-p3/JO6wNwZPYX7MIgMj/0caHt5s+uL51Sxa28/VITxo=";
   };
 
   SETUPTOOLS_SCM_PRETEND_VERSION = version;
