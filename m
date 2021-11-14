From: "Lancelot SIX" <lsix@lancelotsix.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django: remove lsix from maintainers
Date: Sun, 14 Nov 2021 16:31:06 +0000
Message-ID: <145956.patch.2df1f0268bac@nixpkgs.nixlore.dev>
In-Reply-To: <145956@nixpkgs.nixlore.dev>
References: <145956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145956/commits/2df1f0268bac7e7da859d1c01db902736f2cd975
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django/2.nix | 2 +-
 pkgs/development/python-modules/django/3.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django/2.nix b/pkgs/development/python-modules/django/2.nix
index 67946ab0d725..c1e5139d3015 100644
--- a/pkgs/development/python-modules/django/2.nix
+++ b/pkgs/development/python-modules/django/2.nix
@@ -33,6 +33,6 @@ buildPythonPackage rec {
     description = "A high-level Python Web framework";
     homepage = "https://www.djangoproject.com/";
     license = licenses.bsd3;
-    maintainers = with maintainers; [ georgewhewell lsix ];
+    maintainers = with maintainers; [ georgewhewell ];
   };
 }
diff --git a/pkgs/development/python-modules/django/3.nix b/pkgs/development/python-modules/django/3.nix
index cfe9f451ef65..9b8aa8cba8f4 100644
--- a/pkgs/development/python-modules/django/3.nix
+++ b/pkgs/development/python-modules/django/3.nix
@@ -43,6 +43,6 @@ buildPythonPackage rec {
     description = "A high-level Python Web framework";
     homepage = "https://www.djangoproject.com/";
     license = licenses.bsd3;
-    maintainers = with maintainers; [ georgewhewell lsix ];
+    maintainers = with maintainers; [ georgewhewell ];
   };
 }
