From: "fortuneteller2k" <lythe1107@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] interception-tools-plugins.caps2esc: 0.1.3 -> 0.3.2
Date: Sun, 13 Jun 2021 02:04:10 +0000
Message-ID: <126724.patch.2850d06833c3@nixpkgs.nixlore.dev>
In-Reply-To: <126724@nixpkgs.nixlore.dev>
References: <126724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126724/commits/2850d06833c3aa66d85e15021562ab0ae9f07dd4
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/inputmethods/interception-tools/caps2esc.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/inputmethods/interception-tools/caps2esc.nix b/pkgs/tools/inputmethods/interception-tools/caps2esc.nix
index ab4242295a0f..933a731828fb 100644
--- a/pkgs/tools/inputmethods/interception-tools/caps2esc.nix
+++ b/pkgs/tools/inputmethods/interception-tools/caps2esc.nix
@@ -2,13 +2,14 @@
 
 stdenv.mkDerivation rec {
   pname = "caps2esc";
-  version = "0.1.3";
+  version = "0.3.2";
 
   src = fetchFromGitLab {
-    owner = "interception/linux/plugins";
+    group = "interception";
+    owner = "linux/plugins";
     repo = pname;
     rev = "v${version}";
-    sha256 = "10xv56vh5h3lxyii3ni166ddv1sz2pylrjmdwxhb4gd2p5zgl1ji";
+    sha256 = "sha256-gPFElAixiDTTwcl2XKM7MbTkpRrg8ToO5K7H8kz3DHk=";
   };
 
   nativeBuildInputs = [ cmake ];
