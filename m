From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] polaris-web: build-54 -> build-55
Date: Sun, 06 Nov 2022 21:34:55 +0000
Message-ID: <199907.patch.bb2e8de532db@nixpkgs.nixlore.dev>
In-Reply-To: <199907@nixpkgs.nixlore.dev>
References: <199907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199907/commits/bb2e8de532dbf3f5fb1f461ed81fe7f0c4504bb8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/polaris/node-packages.nix | 2 +-
 pkgs/servers/polaris/web.nix           | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/polaris/node-packages.nix b/pkgs/servers/polaris/node-packages.nix
index a8b4c76f133c..07dbc6fb747c 100644
--- a/pkgs/servers/polaris/node-packages.nix
+++ b/pkgs/servers/polaris/node-packages.nix
@@ -3564,7 +3564,7 @@ let
     name = "polaris-web";
     packageName = "polaris-web";
     version = "1.0.0";
-    src = ../../../../../../../../../nix/store/jmc09cn278v9s9s503ani8jn55gqwfx7-source;
+    src = ../../../../../../../../../nix/store/fgp5qgah5zc0x8fx5la4fvnnmp45avzw-source;
     dependencies = [
       sources."@babel/code-frame-7.16.7"
       (sources."@babel/highlight-7.16.10" // {
diff --git a/pkgs/servers/polaris/web.nix b/pkgs/servers/polaris/web.nix
index 4ef4f90ead6f..08dc59e77a9d 100644
--- a/pkgs/servers/polaris/web.nix
+++ b/pkgs/servers/polaris/web.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation rec {
   pname = "polaris-web";
-  version = "build-54";
+  version = "build-55";
 
   src = fetchFromGitHub {
     owner = "agersant";
     repo = "polaris-web";
     rev = "${version}";
-    sha256 = "+Tpj4XgWL1U+Y33YbEruilfV/6WGl8Dtj9FdXm2JVNU=";
+    sha256 = "2XqU4sExF7Or7RxpOK2XU9APtBujfPhM/VkOLKVDvF4=";
   };
 
   nativeBuildInputs = [
