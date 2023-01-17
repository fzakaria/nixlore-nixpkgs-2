From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocminfo: 5.4.1 -> 5.4.2
Date: Tue, 17 Jan 2023 12:00:52 +0000
Message-ID: <211228.patch.ed54aaf0a3c3@nixpkgs.nixlore.dev>
In-Reply-To: <211228@nixpkgs.nixlore.dev>
References: <211228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211228/commits/ed54aaf0a3c368ee7be813df7f39b2ace528e2fb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rocminfo/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/rocminfo/default.nix b/pkgs/development/tools/rocminfo/default.nix
index 64368fa0c95a..1fc30c471d26 100644
--- a/pkgs/development/tools/rocminfo/default.nix
+++ b/pkgs/development/tools/rocminfo/default.nix
@@ -18,7 +18,7 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "5.4.1";
+  version = "5.4.2";
   pname = "rocminfo";
 
   src = fetchFromGitHub {
