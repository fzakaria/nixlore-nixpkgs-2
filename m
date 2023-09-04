From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.django-jinja: update disabled
Date: Mon, 04 Sep 2023 11:33:59 +0000
Message-ID: <253251.patch.75eaca6958d6@nixpkgs.nixlore.dev>
In-Reply-To: <253251@nixpkgs.nixlore.dev>
References: <253251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253251/commits/75eaca6958d673658ef1791f4e5c805f2d148595
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-jinja2/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/django-jinja2/default.nix b/pkgs/development/python-modules/django-jinja2/default.nix
index b316178f13f4c..77d50b65ce6fc 100644
--- a/pkgs/development/python-modules/django-jinja2/default.nix
+++ b/pkgs/development/python-modules/django-jinja2/default.nix
@@ -11,7 +11,7 @@ buildPythonPackage rec {
   pname = "django-jinja";
   version = "2.11.0";
 
-  disabled = pythonOlder "3.6";
+  disabled = pythonOlder "3.8";
 
   format = "setuptools";
 
