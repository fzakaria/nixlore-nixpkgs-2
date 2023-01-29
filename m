From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rpcs3: 0.0.26-14599-d3183708e -> 0.0.26-14637-c471120a8
Date: Sun, 29 Jan 2023 03:54:51 +0000
Message-ID: <213294.patch.10b24321c67e@nixpkgs.nixlore.dev>
In-Reply-To: <213294@nixpkgs.nixlore.dev>
References: <213294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213294/commits/10b24321c67e31fde6a8e4ea2ee59a64d4c156e7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/rpcs3/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/emulators/rpcs3/default.nix b/pkgs/applications/emulators/rpcs3/default.nix
index 93d7a58e3cf4..a97114a07a57 100644
--- a/pkgs/applications/emulators/rpcs3/default.nix
+++ b/pkgs/applications/emulators/rpcs3/default.nix
@@ -9,10 +9,10 @@
 
 let
   # Keep these separate so the update script can regex them
-  rpcs3GitVersion = "14599-d3183708e";
-  rpcs3Version = "0.0.26-14599-d3183708e";
-  rpcs3Revision = "d3183708e81ba2707d39829cc1c0cb226dd9e50e";
-  rpcs3Sha256 = "0lx9v614r9afmfknw9qdwawwayg3z0fj6chbhnfghm2j2zgqqbpi";
+  rpcs3GitVersion = "14637-c471120a8";
+  rpcs3Version = "0.0.26-14637-c471120a8";
+  rpcs3Revision = "c471120a80ec6f12cd4489e1a9be073d7d9c96f2";
+  rpcs3Sha256 = "1fl7zarxbjaz6mi3lqv55kdwpvjfz8d02qfl0655zihwm6zzdny5";
 
   ittapi = fetchFromGitHub {
     owner = "intel";
