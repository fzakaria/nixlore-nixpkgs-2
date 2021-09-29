From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/servers/owncast/default.nix
Date: Wed, 29 Sep 2021 09:07:41 +0000
Message-ID: <139862.patch.9d2621f098f2@nixpkgs.nixlore.dev>
In-Reply-To: <139862@nixpkgs.nixlore.dev>
References: <139862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139862/commits/9d2621f098f26cbc540fc2a2f1181139751d9b28
X-GitHub-Login: MayNiklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/owncast/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/servers/owncast/default.nix b/pkgs/servers/owncast/default.nix
index b852a2332c86..65fa8a0f22e9 100644
--- a/pkgs/servers/owncast/default.nix
+++ b/pkgs/servers/owncast/default.nix
@@ -1,7 +1,6 @@
 { lib, buildGoModule, fetchFromGitHub, nixosTests, bash, which, ffmpeg, makeWrapper, coreutils, ... }:
 
 buildGoModule rec {
-
   pname = "owncast";
   version = "0.0.9";
 
