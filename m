From: "Euan Kemp" <euank@euank.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] pkgs/plex: add version to package path
Date: Thu, 12 Aug 2021 06:40:17 +0000
Message-ID: <133591.patch.d0417f598ce7@nixpkgs.nixlore.dev>
In-Reply-To: <133591@nixpkgs.nixlore.dev>
References: <133591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133591/commits/d0417f598ce7eeec1606f2fef9763806a264d48f
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/plex/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/plex/default.nix b/pkgs/servers/plex/default.nix
index 3d69d2197803..5b979112be35 100644
--- a/pkgs/servers/plex/default.nix
+++ b/pkgs/servers/plex/default.nix
@@ -10,7 +10,7 @@
 }:
 
 buildFHSUserEnv {
-  name = "plexmediaserver";
+  name = "plexmediaserver-${plexRaw.version}";
   inherit (plexRaw) meta;
 
   # This script is run when we start our Plex binary
