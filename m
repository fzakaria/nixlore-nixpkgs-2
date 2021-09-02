From: "Andy Richardson" <andy.john.richardson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] easyeffects: 6.0.3 -> 6.1.0
Date: Thu, 02 Sep 2021 14:25:05 +0000
Message-ID: <136477.patch.ade64c6db4a2@nixpkgs.nixlore.dev>
In-Reply-To: <136477@nixpkgs.nixlore.dev>
References: <136477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136477/commits/ade64c6db4a221d9c44e49c850e9837a6a42179d
X-GitHub-Login: andyrichardson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/easyeffects/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/easyeffects/default.nix b/pkgs/applications/audio/easyeffects/default.nix
index 1e85d57c3f79..a6e5db8326de 100644
--- a/pkgs/applications/audio/easyeffects/default.nix
+++ b/pkgs/applications/audio/easyeffects/default.nix
@@ -32,13 +32,13 @@
 
 stdenv.mkDerivation rec {
   pname = "easyeffects";
-  version = "6.0.3";
+  version = "6.1.0";
 
   src = fetchFromGitHub {
     owner = "wwmm";
     repo = "easyeffects";
     rev = "v${version}";
-    sha256 = "sha256-GzqPC/m/HMthLMamhJ4EXX6fxZYscdX1QmXgqHOPEcg=";
+    sha256 = "sha256-dT4Ogo1+Kc/5tZryh3JTJWmzo2Z+Y2nmgNqq8u7jTdc=";
   };
 
   nativeBuildInputs = [
