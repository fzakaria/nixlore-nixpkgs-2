From: "Moritz Schaefer" <mail@moritzs.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] move scikit-plot to other scikit packages in python-packages.nix
Date: Sat, 30 May 2020 12:22:37 +0000
Message-ID: <89213.patch.80803737ca5c@nixpkgs.nixlore.dev>
In-Reply-To: <89213@nixpkgs.nixlore.dev>
References: <89213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89213/commits/80803737ca5c5002a62c5ecd6328a871c8ad239d
X-GitHub-Login: moritzschaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b9bbc8f11129..0df21eb20721 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5756,6 +5756,8 @@ in {
 
   scikit-fmm = callPackage ../development/python-modules/scikit-fmm { };
 
+  scikit-plot = callPackage ../development/python-modules/scikit-plot { };
+
   scp = callPackage ../development/python-modules/scp {};
 
   seaborn = if isPy3k then
@@ -7419,8 +7421,6 @@ in {
 
   pyensembl = callPackage ../development/python-modules/pyensembl { };
 
-  scikit-plot = callPackage ../development/python-modules/scikit-plot { };
-
   serializable = callPackage ../development/python-modules/serializable { };
 
   tinytimer = callPackage ../development/python-modules/tinytimer { };
