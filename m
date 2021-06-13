From: "fortuneteller2k" <lythe1107@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] interception-tools-plugins.dual-function-keys: 1.1.0 -> 1.4.0
Date: Sun, 13 Jun 2021 02:04:11 +0000
Message-ID: <126724.patch.6cfd6f91af1d@nixpkgs.nixlore.dev>
In-Reply-To: <126724@nixpkgs.nixlore.dev>
References: <126724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126724/commits/6cfd6f91af1dcf5e22e24503cbda5d2cb0f17074
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interception-tools/dual-function-keys.nix             | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/inputmethods/interception-tools/dual-function-keys.nix b/pkgs/tools/inputmethods/interception-tools/dual-function-keys.nix
index 730135e4a7d9..9824a46d43ee 100644
--- a/pkgs/tools/inputmethods/interception-tools/dual-function-keys.nix
+++ b/pkgs/tools/inputmethods/interception-tools/dual-function-keys.nix
@@ -2,16 +2,18 @@
 
 stdenv.mkDerivation rec {
   pname = "dual-function-keys";
-  version = "1.1.0";
+  version = "1.4.0";
 
   src = fetchFromGitLab {
-    owner = "interception/linux/plugins";
+    group = "interception";
+    owner = "linux/plugins";
     repo = pname;
     rev = version;
-    sha256 = "07hksca4g7v4zsvhmhc9j725j3n63fzrkx9sb4a0wrd7rwgr25rz";
+    sha256 = "sha256-xlplbkeptXMBlRnSsc5NgGJfT8aoZxTRgTwTOd7aiWg=";
   };
 
   nativeBuildInputs = [ pkg-config ];
+
   buildInputs = [ libevdev libyamlcpp ];
 
   prePatch = ''
