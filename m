From: "Adam Joseph" <54836058+amjoseph-nixpkgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] Update pkgs/applications/misc/mepo/default.nix
Date: Thu, 01 Sep 2022 20:20:42 +0000
Message-ID: <189344.patch.2fbe1691fdfd@nixpkgs.nixlore.dev>
In-Reply-To: <189344@nixpkgs.nixlore.dev>
References: <189344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189344/commits/2fbe1691fdfde08ea982c4a741c31e6b989cfa71
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/misc/mepo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/mepo/default.nix b/pkgs/applications/misc/mepo/default.nix
index a8270956092d..a141b2a72605 100644
--- a/pkgs/applications/misc/mepo/default.nix
+++ b/pkgs/applications/misc/mepo/default.nix
@@ -18,12 +18,12 @@
 , withX11 ? false
 
 # transmits user's location without asking first
-, geoclueSupport ? false , geoclue2
+, geoclueSupport ? false, geoclue2
 
 # transmits user's location without asking first
 , reportLocationToMozilla ? false
 
-, gpsdSupport ? true , gpsd
+, gpsdSupport ? true, gpsd
 }:
 
 let
