From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/audio/pms/default.nix
Date: Tue, 13 Dec 2022 16:52:52 +0000
Message-ID: <205941.patch.b5f1481e329e@nixpkgs.nixlore.dev>
In-Reply-To: <205941@nixpkgs.nixlore.dev>
References: <205941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205941/commits/b5f1481e329ebcf11de60ee5a788db57c7245d15
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Nikolay Korotkiy <sikmir@disroot.org>
---
 pkgs/applications/audio/pms/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/pms/default.nix b/pkgs/applications/audio/pms/default.nix
index cdebe206746f..bb6d018efe4a 100644
--- a/pkgs/applications/audio/pms/default.nix
+++ b/pkgs/applications/audio/pms/default.nix
@@ -1,6 +1,6 @@
 { lib, fetchFromGitHub, buildGoModule }:
 
-buildGoModule rec {
+buildGoModule {
   pname = "pms";
   version = "unstable-2022-11-12";
 
