From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.google-cloud-securitycenter: remove whitespace
Date: Tue, 01 Mar 2022 01:23:43 +0000
Message-ID: <162285.patch.1f4b6380d690@nixpkgs.nixlore.dev>
In-Reply-To: <162285@nixpkgs.nixlore.dev>
References: <162285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162285/commits/1f4b6380d6903832c20e6cf4c7d4e466965e4b7a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/google-cloud-securitycenter/default.nix      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/google-cloud-securitycenter/default.nix b/pkgs/development/python-modules/google-cloud-securitycenter/default.nix
index 33f5cc1624c0..d49eb3cf3360 100644
--- a/pkgs/development/python-modules/google-cloud-securitycenter/default.nix
+++ b/pkgs/development/python-modules/google-cloud-securitycenter/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage rec {
   pname = "google-cloud-securitycenter";
   version = "1.9.0";
   format = "setuptools";
-  
+
   disabled = pythonOlder "3.6";
 
   src = fetchPypi {
