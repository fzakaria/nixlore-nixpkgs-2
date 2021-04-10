From: "Holger Peters" <holger.peters@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Add pyramid_tm to toplevel
Date: Sat, 10 Apr 2021 10:42:30 +0000
Message-ID: <119007.patch.ecaac9efc2c2@nixpkgs.nixlore.dev>
In-Reply-To: <119007@nixpkgs.nixlore.dev>
References: <119007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119007/commits/ecaac9efc2c2e7b8e0860a3164e36cc84a274882
X-GitHub-Login: HolgerPeters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 486a1b2c21ed..060bc4bc1067 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6234,6 +6234,8 @@ in {
 
   pyramid_multiauth = callPackage ../development/python-modules/pyramid_multiauth { };
 
+  pyramid_tm = callPackage ../development/python-modules/pyramid_tm { };
+
   pyreadability = callPackage ../development/python-modules/pyreadability { };
 
   pyrealsense2 = toPythonModule (pkgs.librealsense.override {
