From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocminfo: 5.4.3 -> 5.4.4
Date: Thu, 23 Mar 2023 10:00:11 +0000
Message-ID: <222695.patch.1ea1361aed8c@nixpkgs.nixlore.dev>
In-Reply-To: <222695@nixpkgs.nixlore.dev>
References: <222695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222695/commits/1ea1361aed8c3794c0fb3c5d132048f669779f5a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rocminfo/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/rocminfo/default.nix b/pkgs/development/tools/rocminfo/default.nix
index 30d4c5a81e26..61488b806e88 100644
--- a/pkgs/development/tools/rocminfo/default.nix
+++ b/pkgs/development/tools/rocminfo/default.nix
@@ -18,7 +18,7 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "5.4.3";
+  version = "5.4.4";
   pname = "rocminfo";
 
   src = fetchFromGitHub {
