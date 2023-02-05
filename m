From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] freeswitch: mark as broken on darwin
Date: Sun, 05 Feb 2023 12:16:54 +0000
Message-ID: <214738.patch.754c0fd34320@nixpkgs.nixlore.dev>
In-Reply-To: <214738@nixpkgs.nixlore.dev>
References: <214738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214738/commits/754c0fd343200dd62a60a6bc847bada5c2189ebc
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0e3da35852bd235d5a609a46c887537a4fae933f)
---
 pkgs/servers/sip/freeswitch/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/sip/freeswitch/default.nix b/pkgs/servers/sip/freeswitch/default.nix
index 7b52d3557f38..b43d31a33f22 100644
--- a/pkgs/servers/sip/freeswitch/default.nix
+++ b/pkgs/servers/sip/freeswitch/default.nix
@@ -153,5 +153,6 @@ stdenv.mkDerivation rec {
     license = lib.licenses.mpl11;
     maintainers = with lib.maintainers; [ misuzu ];
     platforms = with lib.platforms; unix;
+    broken = stdenv.isDarwin;
   };
 }
