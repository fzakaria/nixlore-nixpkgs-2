From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Update pkgs/development/tools/wasmedge/default.nix
Date: Tue, 02 Aug 2022 11:42:52 +0000
Message-ID: <184801.patch.05c3fc6793df@nixpkgs.nixlore.dev>
In-Reply-To: <184801@nixpkgs.nixlore.dev>
References: <184801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184801/commits/05c3fc6793dfb85e986f12eb059856bcb57e181f
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/wasmedge/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/wasmedge/default.nix b/pkgs/development/tools/wasmedge/default.nix
index 43357e9ff7a4..f2a4863ecbca 100644
--- a/pkgs/development/tools/wasmedge/default.nix
+++ b/pkgs/development/tools/wasmedge/default.nix
@@ -6,6 +6,7 @@
 , gtest
 , spdlog
 }:
+
 llvmPackages.stdenv.mkDerivation rec {
   pname = "wasmedge";
   version = "0.10.1";
