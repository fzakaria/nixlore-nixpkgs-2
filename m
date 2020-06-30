From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] toot: fix license
Date: Tue, 30 Jun 2020 17:46:49 +0000
Message-ID: <91870.patch.380c6228be42@nixpkgs.nixlore.dev>
In-Reply-To: <91870@nixpkgs.nixlore.dev>
References: <91870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91870/commits/380c6228be42783fbbcc00cda3bc511d38715a94
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Toot was re-licensed to GPLv3 [1]

[1] https://github.com/ihabunek/toot/commit/beb4b744d7da662974be217266bdc22030dd60d1
---
 pkgs/applications/misc/toot/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/toot/default.nix b/pkgs/applications/misc/toot/default.nix
index 8f701b20e3e8..f46af56ed45f 100644
--- a/pkgs/applications/misc/toot/default.nix
+++ b/pkgs/applications/misc/toot/default.nix
@@ -23,7 +23,7 @@ python3Packages.buildPythonApplication rec {
   meta = with stdenv.lib; {
     description = "Mastodon CLI interface";
     homepage    = "https://github.com/ihabunek/toot";
-    license     = licenses.mit;
+    license     = licenses.gpl3;
     maintainers = [ maintainers.matthiasbeyer ];
   };
 
