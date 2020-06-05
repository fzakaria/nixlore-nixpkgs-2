From: "cmacrae" <hi@cmacr.ae>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yabai: 3.0.2 -> 3.1.0
Date: Fri, 05 Jun 2020 13:13:23 +0000
Message-ID: <89539.patch.74e87de0adf6@nixpkgs.nixlore.dev>
In-Reply-To: <89539@nixpkgs.nixlore.dev>
References: <89539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89539/commits/74e87de0adf603fe08a946dd1199b0b482a71b32
X-GitHub-Login: cmacrae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/yabai/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/darwin/yabai/default.nix b/pkgs/os-specific/darwin/yabai/default.nix
index 0f07fc83e482..b7880a247774 100644
--- a/pkgs/os-specific/darwin/yabai/default.nix
+++ b/pkgs/os-specific/darwin/yabai/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "yabai";
-  version = "3.0.2";
+  version = "3.1.0";
 
   src = fetchFromGitHub {
     owner = "koekeishiya";
     repo = pname;
     rev = "v${version}";
-    sha256 = "16y719384f9bx8zwfsjk5v2nyjyf43m154idsfzxpx0bbl8w5bpj";
+    sha256 = "11hdssqi8j39ihflx0bwxrn2zkmpp3rb8za7wwgrq3jm8h3a76c6";
   };
 
   buildInputs = [ Carbon Cocoa ScriptingBridge ];
