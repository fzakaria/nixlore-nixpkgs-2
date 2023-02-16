From: "bolive-hax" <flandre@no.where>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] typo
Date: Thu, 16 Feb 2023 23:03:52 +0000
Message-ID: <216713.patch.ef37a35c745c@nixpkgs.nixlore.dev>
In-Reply-To: <216713@nixpkgs.nixlore.dev>
References: <216713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216713/commits/ef37a35c745c66e48e4f51f2c7668719e259eb3a
X-GitHub-Login: bolives-hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/p2p/rutorrent/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/p2p/rutorrent/default.nix b/pkgs/applications/networking/p2p/rutorrent/default.nix
index 3d7fc10d8247..1b22c27b29a5 100644
--- a/pkgs/applications/networking/p2p/rutorrent/default.nix
+++ b/pkgs/applications/networking/p2p/rutorrent/default.nix
@@ -2,7 +2,7 @@
 
 stdenv.mkDerivation rec {
   pname = "rutorrent";
-  version = "4.2.10-hotfix";
+  version = "4.2.10";
 
   src = fetchFromGitHub {
     owner = "Novik";
