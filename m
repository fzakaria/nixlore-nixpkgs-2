From: "Ember Keske" <ember.keske@wobcom.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] youtrack: 2021.4.35970 -> 2022.3.65371
Date: Thu, 16 Feb 2023 22:35:35 +0000
Message-ID: <216709.patch.e6165065a8aa@nixpkgs.nixlore.dev>
In-Reply-To: <216709@nixpkgs.nixlore.dev>
References: <216709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216709/commits/e6165065a8aa8d274f69b1adcddcd059cdb66f2e
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f79e8d64423a59de656ee324f65a9b2bb7213e0f)
---
 pkgs/servers/jetbrains/youtrack.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/jetbrains/youtrack.nix b/pkgs/servers/jetbrains/youtrack.nix
index 19a82bd8b939..31b4a457ec86 100644
--- a/pkgs/servers/jetbrains/youtrack.nix
+++ b/pkgs/servers/jetbrains/youtrack.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "youtrack";
-  version = "2021.4.35970";
+  version = "2022.3.65371";
 
   jar = fetchurl {
     url = "https://download.jetbrains.com/charisma/${pname}-${version}.jar";
-    sha256 = "sha256-HB515TS0XXEAiT463nVHP/naeoF7nmeB+6EK0NJ+5c0=";
+    sha256 = "sha256-NQKWmKEq5ljUXd64zY27Nj8TU+uLdA37chbFVdmwjNs=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
