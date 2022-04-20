From: "Darwin Corn" <darwin.corn@avalara.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spacebar: 1.2.1 -> 1.4.0
Date: Wed, 20 Apr 2022 14:47:30 +0000
Message-ID: <169448.patch.3f72ed372aa2@nixpkgs.nixlore.dev>
In-Reply-To: <169448@nixpkgs.nixlore.dev>
References: <169448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169448/commits/3f72ed372aa235e38298320c5f94d41d02cc09cc
X-GitHub-Login: avaDarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/spacebar/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/darwin/spacebar/default.nix b/pkgs/os-specific/darwin/spacebar/default.nix
index 8cfbaa3f9a3b..2656c10f6dc3 100644
--- a/pkgs/os-specific/darwin/spacebar/default.nix
+++ b/pkgs/os-specific/darwin/spacebar/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "spacebar";
-  version = "1.2.1";
+  version = "1.4.0";
 
   src = fetchFromGitHub {
     owner = "cmacrae";
     repo = pname;
     rev = "v${version}";
-    sha256 = "0f5ddn3sx13rwwh0nfl784160s8ml3m5593d5fz2b1996aznzrsx";
+    sha256 = "sha256-4LiG43kPZtsm7SQ/28RaGMpYsDshCaGvc1mouPG3jFM=";
   };
 
   buildInputs = [ Carbon Cocoa ScriptingBridge SkyLight ];
