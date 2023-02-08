From: "Jason Yundt" <jason@jasonyundt.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] godot_4: 4.0-beta16 -> 4.0-beta17
Date: Wed, 08 Feb 2023 12:19:32 +0000
Message-ID: <215297.patch.c90b9015c8c2@nixpkgs.nixlore.dev>
In-Reply-To: <215297@nixpkgs.nixlore.dev>
References: <215297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215297/commits/c90b9015c8c2b91c6cab3e9c5e8d67950ccf41af
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: <https://godotengine.org/article/dev-snapshot-godot-4-0-beta-17/>
---
 pkgs/development/tools/godot/4/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/godot/4/default.nix b/pkgs/development/tools/godot/4/default.nix
index 5732b8f44f62..995ecafa1a9f 100644
--- a/pkgs/development/tools/godot/4/default.nix
+++ b/pkgs/development/tools/godot/4/default.nix
@@ -53,13 +53,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "godot";
-  version = "4.0-beta16";
+  version = "4.0-beta17";
 
   src = fetchFromGitHub {
     owner = "godotengine";
     repo = "godot";
-    rev = "518b9e5801a19229805fe837d7d0cf92920ad413";
-    sha256 = "sha256-45x4moHOn/PWRazuJ/CBb3WYaPZqv4Sn8ZIugUSaVjY=";
+    rev = "c40020513ac8201a449b5ae2eeb58fef0ce0a2a4";
+    sha256 = "ZsizFBcwr+bkI1gE3gYHkra0Ip7Mton/l8SHKlQr4ho=";
   };
 
   nativeBuildInputs = [
