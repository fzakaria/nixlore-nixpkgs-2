From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zoneminder: mark borken
Date: Wed, 05 Jan 2022 05:49:08 +0000
Message-ID: <153561.patch.f624371e7abf@nixpkgs.nixlore.dev>
In-Reply-To: <153561@nixpkgs.nixlore.dev>
References: <153561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153561/commits/f624371e7abf552b77c1d82b0c4b7e0c7421bbe4
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/zoneminder/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/zoneminder/default.nix b/pkgs/servers/zoneminder/default.nix
index b0828de006f7..002a7ab7fc78 100644
--- a/pkgs/servers/zoneminder/default.nix
+++ b/pkgs/servers/zoneminder/default.nix
@@ -201,5 +201,8 @@ in stdenv.mkDerivation rec {
     license = licenses.gpl3;
     maintainers = [ ];
     platforms = platforms.unix;
+
+    # https://github.com/ZoneMinder/ no longer exists
+    broken = true;
   };
 }
