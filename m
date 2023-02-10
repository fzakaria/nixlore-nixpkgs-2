From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocminfo: 5.4.2 -> 5.4.3
Date: Fri, 10 Feb 2023 14:15:51 +0000
Message-ID: <215687.patch.a8543f1b20cc@nixpkgs.nixlore.dev>
In-Reply-To: <215687@nixpkgs.nixlore.dev>
References: <215687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215687/commits/a8543f1b20cc98548d9e7b8e91a033015b05690b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rocminfo/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/rocminfo/default.nix b/pkgs/development/tools/rocminfo/default.nix
index 21e77ce5f487..30d4c5a81e26 100644
--- a/pkgs/development/tools/rocminfo/default.nix
+++ b/pkgs/development/tools/rocminfo/default.nix
@@ -18,7 +18,7 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "5.4.2";
+  version = "5.4.3";
   pname = "rocminfo";
 
   src = fetchFromGitHub {
