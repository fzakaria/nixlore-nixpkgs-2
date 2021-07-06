From: "Felix Andreas" <felix.andreas95@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] Update pkgs/applications/audio/zrythm/default.nix
Date: Tue, 06 Jul 2021 16:02:15 +0000
Message-ID: <129457.patch.b98eb3209c1f@nixpkgs.nixlore.dev>
In-Reply-To: <129457@nixpkgs.nixlore.dev>
References: <129457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129457/commits/b98eb3209c1fa92f2f89a287c3ac63460b4f807b
X-GitHub-Login: felix-andreas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/audio/zrythm/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/audio/zrythm/default.nix b/pkgs/applications/audio/zrythm/default.nix
index 5712fdd74753..ca62314d70c0 100644
--- a/pkgs/applications/audio/zrythm/default.nix
+++ b/pkgs/applications/audio/zrythm/default.nix
@@ -142,7 +142,6 @@ stdenv.mkDerivation rec {
     patchShebangs tools/check_have_unlimited_memlock.sh
   '';
 
-
   meta = with lib; {
     homepage = "https://www.zrythm.org";
     description = "highly automated and intuitive digital audio workstation";
