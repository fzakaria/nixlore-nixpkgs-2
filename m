From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libngspice: enable parallel building
Date: Thu, 25 May 2023 14:37:06 +0000
Message-ID: <234004.patch.45288180b934@nixpkgs.nixlore.dev>
In-Reply-To: <234004@nixpkgs.nixlore.dev>
References: <234004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234004/commits/45288180b93449cef1ffba8a9e9048912e83fb8c
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libngspice/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/libngspice/default.nix b/pkgs/development/libraries/libngspice/default.nix
index 5537bb0ca4b1..c6e787eda618 100644
--- a/pkgs/development/libraries/libngspice/default.nix
+++ b/pkgs/development/libraries/libngspice/default.nix
@@ -37,6 +37,8 @@ stdenv.mkDerivation rec {
     "--enable-cider"
   ];
 
+  enableParallelBuilding = true;
+
   meta = with lib; {
     description = "The Next Generation Spice (Electronic Circuit Simulator)";
     homepage = "http://ngspice.sourceforge.net";
