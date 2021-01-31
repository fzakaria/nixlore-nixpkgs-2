From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python37Packages.django-cors-headers: 3.6.0 -> 3.7.0
Date: Sun, 31 Jan 2021 05:52:31 +0000
Message-ID: <111395.patch.18ff61e50a55@nixpkgs.nixlore.dev>
In-Reply-To: <111395@nixpkgs.nixlore.dev>
References: <111395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111395/commits/18ff61e50a5516bef8daa768b77f4f2993687861
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-cors-headers/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-cors-headers/default.nix b/pkgs/development/python-modules/django-cors-headers/default.nix
index 313ae32f04e3..ae13d50f252a 100644
--- a/pkgs/development/python-modules/django-cors-headers/default.nix
+++ b/pkgs/development/python-modules/django-cors-headers/default.nix
@@ -6,11 +6,11 @@
 
 buildPythonPackage rec {
   pname = "django-cors-headers";
-  version = "3.6.0";
+  version = "3.7.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "5665fc1b1aabf1b678885cf6f8f8bd7da36ef0a978375e767d491b48d3055d8f";
+    sha256 = "96069c4aaacace786a34ee7894ff680780ec2644e4268b31181044410fecd12e";
   };
 
   propagatedBuildInputs = [ django ];
