From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsv: 0.3.5-alpha -> 0.3.6-alpha
Date: Sat, 01 Apr 2023 14:25:57 +0000
Message-ID: <224225.patch.59ef8c5a199a@nixpkgs.nixlore.dev>
In-Reply-To: <224225@nixpkgs.nixlore.dev>
References: <224225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224225/commits/59ef8c5a199a6ea8c9269d607fb31954e2396671
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/liquidaty/zsv/releases/tag/v0.3.6-alpha
---
 pkgs/development/tools/zsv/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/zsv/default.nix b/pkgs/development/tools/zsv/default.nix
index 639b9bcb4b26..7c262ba2035a 100644
--- a/pkgs/development/tools/zsv/default.nix
+++ b/pkgs/development/tools/zsv/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "zsv";
-  version = "0.3.5-alpha";
+  version = "0.3.6-alpha";
 
   src = fetchFromGitHub {
     owner = "liquidaty";
     repo = "zsv";
     rev = "v${version}";
-    hash = "sha256-HW/w2bJVnTELh36rUfGIzAsc6e+PTBGsAdHDz7gFAdI=";
+    hash = "sha256-P4xgWmNPBmuB87jsQvoyuRFCYkD4n/mTd04ZPfaf5ZE=";
   };
 
   nativeBuildInputs = [ perl ];
