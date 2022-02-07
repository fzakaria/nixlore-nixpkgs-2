From: "Jonathan Strickland" <djanatyn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] airsonic: fix services.airsonic.listenAddress doc
Date: Mon, 07 Feb 2022 01:18:56 +0000
Message-ID: <158421.patch.a9fb76df59f2@nixpkgs.nixlore.dev>
In-Reply-To: <158421@nixpkgs.nixlore.dev>
References: <158421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158421/commits/a9fb76df59f210f40e15a6ff8e293da9ddb909f2
X-GitHub-Login: djanatyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ted Reed <ted.reed@gmail.com>
---
 nixos/modules/services/misc/airsonic.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/nixos/modules/services/misc/airsonic.nix b/nixos/modules/services/misc/airsonic.nix
index 533a3d367a32..d7d11217696a 100644
--- a/nixos/modules/services/misc/airsonic.nix
+++ b/nixos/modules/services/misc/airsonic.nix
@@ -38,9 +38,6 @@ in {
         default = "127.0.0.1";
         description = ''
           The host name or IP address on which to bind Airsonic.
-          Only relevant if you have multiple network interfaces and want
-          to make Airsonic available on only one of them. The default value
-          will bind Airsonic to all available network interfaces.
         '';
       };
 
