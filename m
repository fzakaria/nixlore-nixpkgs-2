From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.desktop-notifier: 3.3.2 -> 3.3.4
Date: Fri, 04 Mar 2022 12:22:08 +0000
Message-ID: <162762.patch.7cfa51f23aa3@nixpkgs.nixlore.dev>
In-Reply-To: <162762@nixpkgs.nixlore.dev>
References: <162762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162762/commits/7cfa51f23aa335aea055b6edb01f7ae13f7c538e
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/desktop-notifier/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/desktop-notifier/default.nix b/pkgs/development/python-modules/desktop-notifier/default.nix
index 51d041e3a808..3e4ff3c350cd 100644
--- a/pkgs/development/python-modules/desktop-notifier/default.nix
+++ b/pkgs/development/python-modules/desktop-notifier/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "desktop-notifier";
-  version = "3.3.2";
+  version = "3.3.4";
   disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "SamSchott";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-h7an/Fm9pNnThCHXg9PAKG822dqXE/CUuW8lDJlwMfw=";
+    sha256 = "sha256-X0tizMD/2hfYKBk+zGqfyU5yYjqM4cQiS/uI6GuVmew=";
   };
 
   propagatedBuildInputs = [
@@ -28,6 +28,8 @@ buildPythonPackage rec {
     dbus-next
   ];
 
+  format = "pyproject";
+
   # no tests available, do the imports check instead
   doCheck = false;
   pythonImportsCheck = [ "desktop_notifier" ];
