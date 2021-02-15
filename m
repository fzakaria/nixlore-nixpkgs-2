From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] metabase: 0.37.8 -> 0.37.9
Date: Mon, 15 Feb 2021 04:30:58 +0000
Message-ID: <113174.patch.00b1f4ae513a@nixpkgs.nixlore.dev>
In-Reply-To: <113174@nixpkgs.nixlore.dev>
References: <113174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113174/commits/00b1f4ae513af839ce1ff669d1716354c53e4279
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/metabase/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/metabase/default.nix b/pkgs/servers/metabase/default.nix
index 48b5a7195b5b..601afda88f64 100644
--- a/pkgs/servers/metabase/default.nix
+++ b/pkgs/servers/metabase/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "metabase";
-  version = "0.37.8";
+  version = "0.37.9";
 
   src = fetchurl {
     url = "https://downloads.metabase.com/v${version}/metabase.jar";
-    sha256 = "sha256-T3isJcnDUvN4TCd9tZA1p46pamhdPSwIKKAOr6+1F30=";
+    sha256 = "sha256-teL2yGzLVJuDvQDbj/KCqvAec8n1uWg/IqCXsJCupsY=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
