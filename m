From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openlinkhub: 0.9.6 -> 0.9.7
Date: Sun, 13 Dec 2026 08:38:21 +0000
Message-ID: <601744.patch.dac583832624@nixpkgs.nixlore.dev>
In-Reply-To: <601744@nixpkgs.nixlore.dev>
References: <601744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601744/commits/dac5838326242a3e1296ea67cea5234ad2865fc5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openlinkhub/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openlinkhub/package.nix b/pkgs/by-name/op/openlinkhub/package.nix
index cfbbbe123976..09b2763b832e 100644
--- a/pkgs/by-name/op/openlinkhub/package.nix
+++ b/pkgs/by-name/op/openlinkhub/package.nix
@@ -11,13 +11,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "openlinkhub";
-  version = "0.9.6";
+  version = "0.9.7";
 
   src = fetchFromGitHub {
     owner = "jurkovic-nikola";
     repo = "OpenLinkHub";
     tag = finalAttrs.version;
-    hash = "sha256-YkjJG2yKiuwYmMNbDbpi8aDPVJYtfVaU9Q8FOJMJ810=";
+    hash = "sha256-Zio60s+9QfhzvFiBYbzJk7nudnxrjaFVS53T12wgjy0=";
   };
 
   proxyVendor = true;
