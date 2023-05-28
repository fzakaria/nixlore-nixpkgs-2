From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] seqtk: 1.3 -> 1.4
Date: Sun, 28 May 2023 06:53:06 +0000
Message-ID: <234572.patch.bebbc418d4f9@nixpkgs.nixlore.dev>
In-Reply-To: <234572@nixpkgs.nixlore.dev>
References: <234572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234572/commits/bebbc418d4f91a6eef197dff2f8bf869ec50fafe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/biology/seqtk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/biology/seqtk/default.nix b/pkgs/applications/science/biology/seqtk/default.nix
index 4b855f5c0205..90bd4bb3c65e 100644
--- a/pkgs/applications/science/biology/seqtk/default.nix
+++ b/pkgs/applications/science/biology/seqtk/default.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation rec {
   pname = "seqtk";
-  version = "1.3";
+  version = "1.4";
 
   src = fetchFromGitHub {
     owner = "lh3";
     repo = "seqtk";
     rev = "v${version}";
-    hash = "sha256-1Hw/lnoFQumuEJg1n2C6vnWkBa+VLiEiDrosghSm360=";
+    hash = "sha256-W6IUn7R9tlnWrKe/qOHJL+43AL4EZB7zj7M5u9l83WE=";
   };
 
   buildInputs = [ zlib libdeflate isa-l ];
