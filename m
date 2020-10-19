From: "V" <v@anomalous.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpd: remove unused fetchpatch argument
Date: Mon, 19 Oct 2020 13:01:08 +0000
Message-ID: <101070.patch.3c782416636b@nixpkgs.nixlore.dev>
In-Reply-To: <101070@nixpkgs.nixlore.dev>
References: <101070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101070/commits/3c782416636b4bfc580a900df845a3e0ae136694
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This argument is no longer referenced anywhere as of #93143.
---
 pkgs/servers/mpd/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/servers/mpd/default.nix b/pkgs/servers/mpd/default.nix
index e52e3ee664b5..c86f8b2f4df1 100644
--- a/pkgs/servers/mpd/default.nix
+++ b/pkgs/servers/mpd/default.nix
@@ -24,7 +24,6 @@
 , python3Packages # for sphinx-build
 # For tests
 , gtest
-, fetchpatch # used to fetch an upstream patch fixing a failing test
 , zip
 }:
 
