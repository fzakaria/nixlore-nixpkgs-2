From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yices: 2.6.2 -> 2.6.4
Date: Thu, 28 Oct 2021 06:49:53 +0000
Message-ID: <143311.patch.3171891f71d6@nixpkgs.nixlore.dev>
In-Reply-To: <143311@nixpkgs.nixlore.dev>
References: <143311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143311/commits/3171891f71d63151f7e50f53cdf7bda8b3c8e680
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/logic/yices/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/logic/yices/default.nix b/pkgs/applications/science/logic/yices/default.nix
index c5fc3a738373..308a4b409492 100644
--- a/pkgs/applications/science/logic/yices/default.nix
+++ b/pkgs/applications/science/logic/yices/default.nix
@@ -3,13 +3,13 @@
 stdenv.mkDerivation rec {
   pname = "yices";
   # We never want X.Y.${odd} versions as they are moving development tags.
-  version = "2.6.2";
+  version = "2.6.4";
 
   src = fetchFromGitHub {
     owner  = "SRI-CSL";
     repo   = "yices2";
     rev    = "Yices-${version}";
-    sha256 = "1jx3854zxvfhxrdshbipxfgyq1yxb9ll9agjc2n0cj4vxkjyh9mn";
+    sha256 = "sha256-qdxh86CkKdm65oHcRgaafTG9GUOoIgTDjeWmRofIpNE=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
