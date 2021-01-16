From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flent: 1.3.2 -> 2.0.0
Date: Sat, 16 Jan 2021 02:54:17 +0000
Message-ID: <109488.patch.5d2b382a9ec6@nixpkgs.nixlore.dev>
In-Reply-To: <109488@nixpkgs.nixlore.dev>
References: <109488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109488/commits/5d2b382a9ec66a8e5035162a75d33ab3c86ff3f2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/flent/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/flent/default.nix b/pkgs/applications/networking/flent/default.nix
index 5f9350b70cd8..5d4b1398f1e0 100644
--- a/pkgs/applications/networking/flent/default.nix
+++ b/pkgs/applications/networking/flent/default.nix
@@ -3,10 +3,10 @@
 
 buildPythonApplication rec {
   pname = "flent";
-  version = "1.3.2";
+  version = "2.0.0";
   src = fetchPypi {
     inherit pname version;
-    sha256 = "1k265xxxjld6q38m9lsgy7p0j70qp9a49vh9zg0njbi4i21lxq23";
+    sha256 = "8a9c33336f828b4e8621c59ae74e28c33b501a5ba074470041ff6aa897c15ce9";
   };
 
   buildInputs = [ sphinx ];
