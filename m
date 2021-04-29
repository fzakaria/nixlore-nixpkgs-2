From: "Hubert Jasudowicz" <hubert.jasudowicz@cert.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.karton-yaramatcher: 1.0.0 -> 1.1.0
Date: Thu, 29 Apr 2021 22:09:40 +0000
Message-ID: <121211.patch.4c0f440fb0d8@nixpkgs.nixlore.dev>
In-Reply-To: <121211@nixpkgs.nixlore.dev>
References: <121211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121211/commits/4c0f440fb0d83786561d263d6607d1c248e70c1d
X-GitHub-Login: chivay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/karton-yaramatcher/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/karton-yaramatcher/default.nix b/pkgs/development/python-modules/karton-yaramatcher/default.nix
index afe6f2aaa443..f64ee17f8434 100644
--- a/pkgs/development/python-modules/karton-yaramatcher/default.nix
+++ b/pkgs/development/python-modules/karton-yaramatcher/default.nix
@@ -8,13 +8,13 @@
 
 buildPythonPackage rec {
   pname = "karton-yaramatcher";
-  version = "1.0.0";
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "CERT-Polska";
     repo = pname;
     rev = "v${version}";
-    sha256 = "093h5hbx2ss4ly523gvf10a5ky3vvin6wipigvhx13y1rdxl6c9n";
+    sha256 = "0yb9l5z826zli5cpcj234dmjdjha2g1lcwxyvpxm95whkhapc2cf";
   };
 
   propagatedBuildInputs = [
