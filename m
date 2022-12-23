From: "Luiz Irber" <contact+github@luizirber.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/24] python3Packages.filelock: 3.8.0 -> 3.8.2
Date: Fri, 23 Dec 2022 02:40:11 +0000
Message-ID: <207364.patch.fe9d7debcc43@nixpkgs.nixlore.dev>
In-Reply-To: <207364@nixpkgs.nixlore.dev>
References: <207364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207364/commits/fe9d7debcc4385957f77e24536c39438476c2c1b
X-GitHub-Login: luizirber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/filelock/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/filelock/default.nix b/pkgs/development/python-modules/filelock/default.nix
index 7afb72545147..ed2322194d1e 100644
--- a/pkgs/development/python-modules/filelock/default.nix
+++ b/pkgs/development/python-modules/filelock/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "filelock";
-  version = "3.8.0";
+  version = "3.8.2";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-VUR8qmZvIZjFtrE6JtIITSb6WxFcANBlZkshJGgMTtw=";
+    hash = "sha256-dWX2KOpWv82OVOQr3FXaiZyFwav+G1vP0UfpGIzrs7I=";
   };
 
   nativeBuildInputs = [
