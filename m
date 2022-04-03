From: "pacien" <pacien.trangirard@pacien.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] goosepaper: 0.5.0 -> unstable-2022-02-07 (WIP)
Date: Sun, 03 Apr 2022 13:39:03 +0000
Message-ID: <167039.patch.46761c692314@nixpkgs.nixlore.dev>
In-Reply-To: <167039@nixpkgs.nixlore.dev>
References: <167039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167039/commits/46761c692314e5966019418466dd6b85fe6795cc
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/goosepaper/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/goosepaper/default.nix b/pkgs/applications/misc/goosepaper/default.nix
index 28cacf10bd11..b0d0d5f0bdd1 100644
--- a/pkgs/applications/misc/goosepaper/default.nix
+++ b/pkgs/applications/misc/goosepaper/default.nix
@@ -52,13 +52,13 @@ let
 
 in buildPythonApplication rec {
   pname = "goosepaper";
-  version = "0.5.0";
+  version = "unstable-2022-02-07";
 
   src = fetchFromGitHub {
     owner = "j6k4m8";
     repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-RKz84yZKFy5HOYYWcPkAFdOI+/zK2Jy9BvYetTuG4cA=";
+    rev = "b135ca43b757cb5b231586787be552ec7519d28a";
+    sha256 = "sha256-6qp5lscy45obnR00TMBdSKsl5ITRxuphF6bdg5ebUKA=";
   };
 
   postPatch = ''
