From: "Dylan Baker" <dylan@pnwbakers.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] manuskript: 0.11.0 -> 0.12.0
Date: Sun, 24 Oct 2021 05:04:14 +0000
Message-ID: <142710.patch.140ca5ebadc2@nixpkgs.nixlore.dev>
In-Reply-To: <142710@nixpkgs.nixlore.dev>
References: <142710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142710/commits/140ca5ebadc2d4f13b57762475428be069c42c50
X-GitHub-Login: dcbaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/manuskript/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/manuskript/default.nix b/pkgs/applications/editors/manuskript/default.nix
index 3d3fa196117f..2ab89296fd01 100644
--- a/pkgs/applications/editors/manuskript/default.nix
+++ b/pkgs/applications/editors/manuskript/default.nix
@@ -2,7 +2,7 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "manuskript";
-  version = "0.11.0";
+  version = "0.12.0";
 
   format = "other";
 
@@ -10,7 +10,7 @@ python3Packages.buildPythonApplication rec {
     repo = pname;
     owner = "olivierkes";
     rev = version;
-    sha256 = "1l6l9k6k69yv8xqpll0zv9cwdqqg4zvxy90l6sx5nv2yywh5crla";
+    sha256 = "0gfwwnpjslb0g8y3v9ha4sd8in6bpy6bhi4rn4hmfd2vmq2flpbd";
   };
 
   nativeBuildInputs = [ wrapQtAppsHook ];
