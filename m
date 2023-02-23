From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dcap: 2.47.12 -> 2.47.14
Date: Thu, 23 Feb 2023 10:22:22 +0000
Message-ID: <217821.patch.36c8cb2406c8@nixpkgs.nixlore.dev>
In-Reply-To: <217821@nixpkgs.nixlore.dev>
References: <217821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217821/commits/36c8cb2406c8300a659b4b8ae01b999f26a0104b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/dcap/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/dcap/default.nix b/pkgs/tools/networking/dcap/default.nix
index 3a19bf627a13..4045748fc447 100644
--- a/pkgs/tools/networking/dcap/default.nix
+++ b/pkgs/tools/networking/dcap/default.nix
@@ -10,13 +10,13 @@
 }:
 stdenv.mkDerivation rec {
   pname = "dcap";
-  version = "2.47.12";
+  version = "2.47.14";
 
   src = fetchFromGitHub {
     owner = "dCache";
     repo = "dcap";
     rev = version;
-    sha256 = "sha256-pNLEN1YLQGMJNuv8n6bec3qONbwNOYbYDDvkwuP5AR4=";
+    sha256 = "sha256-hn4nkFTIbSUUhvf9UfsEqVhphAdNWmATaCrv8jOuC0Y=";
   };
 
   nativeBuildInputs = [ autoconf automake libtool ];
