From: "Nicolas Berbiche" <nicolas@normie.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nwg-wrapper: 0.0.2 -> 0.1.0
Date: Mon, 15 Nov 2021 22:48:09 +0000
Message-ID: <146196.patch.28d6e6ffd624@nixpkgs.nixlore.dev>
In-Reply-To: <146196@nixpkgs.nixlore.dev>
References: <146196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146196/commits/28d6e6ffd624c4ef6effeea33d3db4744477ef30
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/nwg-wrapper/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/nwg-wrapper/default.nix b/pkgs/applications/misc/nwg-wrapper/default.nix
index 043ea23e3a73..b273dd11d21c 100644
--- a/pkgs/applications/misc/nwg-wrapper/default.nix
+++ b/pkgs/applications/misc/nwg-wrapper/default.nix
@@ -2,13 +2,13 @@
 
 python3Packages.buildPythonPackage rec {
   pname = "nwg-wrapper";
-  version = "0.0.2";
+  version = "0.1.0";
 
   src = fetchFromGitHub {
     owner = "nwg-piotr";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-LkAB0MrwQxP3X7glfSnI0GZMv8tjaeSOz7WSOW33wuo=";
+    sha256 = "sha256-Wt4NKgiU3OKLh2jLtawkFDyZ+vjRLl7m6ZJ+JJfzfXY=";
   };
 
   nativeBuildInputs = [ gobject-introspection wrapGAppsHook ];
