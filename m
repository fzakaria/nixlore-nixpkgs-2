From: "Heinz Deinhart" <w_github@nix.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ddnet: 16.0.2 -> 16.0.3
Date: Wed, 30 Mar 2022 08:01:16 +0000
Message-ID: <166379.patch.104d8c8f80cf@nixpkgs.nixlore.dev>
In-Reply-To: <166379@nixpkgs.nixlore.dev>
References: <166379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166379/commits/104d8c8f80cf0527f4e384e67ea6564d22a44e4e
X-GitHub-Login: atemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/ddnet/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/ddnet/default.nix b/pkgs/games/ddnet/default.nix
index 7f02b86eceb5..54335279feda 100644
--- a/pkgs/games/ddnet/default.nix
+++ b/pkgs/games/ddnet/default.nix
@@ -26,13 +26,13 @@
 
 stdenv.mkDerivation rec {
   pname = "ddnet";
-  version = "16.0.2";
+  version = "16.0.3";
 
   src = fetchFromGitHub {
     owner = "ddnet";
     repo = pname;
     rev = version;
-    sha256 = "sha256-zPXXBZWxO38PXMtCzXE+PykXD0hqog2VgX5P9fowSjM=";
+    sha256 = "sha256-9hjVAtnn+dTBNCu6E90CtjGTAStmVTsQFm2UYq68xcM=";
   };
 
   nativeBuildInputs = [ cmake ninja pkg-config ];
