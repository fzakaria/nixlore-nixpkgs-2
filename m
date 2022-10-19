From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rpcs3: 0.0.24-14263-0737c788f -> 0.0.24-14289-0da81d22d
Date: Wed, 19 Oct 2022 04:24:49 +0000
Message-ID: <196695.patch.d4a340b8b81f@nixpkgs.nixlore.dev>
In-Reply-To: <196695@nixpkgs.nixlore.dev>
References: <196695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196695/commits/d4a340b8b81fbf2893855d0b2cad4ea43e3054f8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/rpcs3/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/emulators/rpcs3/default.nix b/pkgs/applications/emulators/rpcs3/default.nix
index dd23593bf2fa..88c0ced4a249 100644
--- a/pkgs/applications/emulators/rpcs3/default.nix
+++ b/pkgs/applications/emulators/rpcs3/default.nix
@@ -9,10 +9,10 @@
 
 let
   # Keep these separate so the update script can regex them
-  rpcs3GitVersion = "14263-0737c788f";
-  rpcs3Version = "0.0.24-14263-0737c788f";
-  rpcs3Revision = "0737c788fc8b8b33d79c620065c5fc4990dbed80";
-  rpcs3Sha256 = "1r7ibbzdmm5ikk0856hy46c8466liz5jsiqzcqvbdr8jbwdcdmg9";
+  rpcs3GitVersion = "14289-0da81d22d";
+  rpcs3Version = "0.0.24-14289-0da81d22d";
+  rpcs3Revision = "0da81d22d340dca1ac098a9de5274641bdc77869";
+  rpcs3Sha256 = "0qblfsdyngj8bb7g49am0q0mq5llwx3g4x4gi6h0jynk0d9j0ir0";
 
   ittapi = fetchFromGitHub {
     owner = "intel";
