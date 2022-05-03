From: "Niklas" <44636701+MayNiklas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unifi: 7.0.25 -> 7.1.61
Date: Tue, 03 May 2022 17:00:27 +0000
Message-ID: <171417.patch.d1e71bf6abd8@nixpkgs.nixlore.dev>
In-Reply-To: <171417@nixpkgs.nixlore.dev>
References: <171417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171417/commits/d1e71bf6abd884795efdf806735779574576b5f1
X-GitHub-Login: MayNiklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/unifi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/unifi/default.nix b/pkgs/servers/unifi/default.nix
index db4ec8b891d6..6c0a505d523e 100644
--- a/pkgs/servers/unifi/default.nix
+++ b/pkgs/servers/unifi/default.nix
@@ -65,7 +65,7 @@ in rec {
   };
 
   unifi7 = generic {
-    version = "7.0.25";
-    sha256 = "sha256-DZi2xy6mS3hfqxX1ikiHKPlJ12eaoZVgyl9jKYt91hg=";
+    version = "7.1.61";
+    sha256 = "sha256-7Ac8BjlBLCslSU6IZK0EtheKz4CtH7tcmR8J2rUGYbs=";
   };
 }
