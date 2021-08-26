From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/networking/irc/weechat/scripts/edit/default.nix
Date: Thu, 26 Aug 2021 12:23:26 +0000
Message-ID: <135786.patch.950485ee1a2c@nixpkgs.nixlore.dev>
In-Reply-To: <135786@nixpkgs.nixlore.dev>
References: <135786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135786/commits/950485ee1a2c5425bdf6f08b0abbd70bf48e4421
X-GitHub-Login: eraserhd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/irc/weechat/scripts/edit/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/irc/weechat/scripts/edit/default.nix b/pkgs/applications/networking/irc/weechat/scripts/edit/default.nix
index 5d5b814d396e..5f91417b76fa 100644
--- a/pkgs/applications/networking/irc/weechat/scripts/edit/default.nix
+++ b/pkgs/applications/networking/irc/weechat/scripts/edit/default.nix
@@ -1,13 +1,13 @@
 { lib, stdenv, fetchFromGitHub, weechat }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation rec {
   pname = "edit-weechat";
   version = "1.0.2";
 
   src = fetchFromGitHub {
     owner = "keith";
     repo = "edit-weechat";
-    rev = "1.0.2";
+    rev = version;
     sha256 = "1s42r0l0xkhlp6rbc23cm4vlda91il6cg53w33hqfhd2wz91s66w";
   };
 
