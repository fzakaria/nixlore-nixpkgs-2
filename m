From: "Pablo Ovelleiro Corral" <github@pablo.tools>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Update pkgs/applications/office/zk/default.nix
Date: Tue, 26 Oct 2021 14:05:31 +0000
Message-ID: <143020.patch.abe3469fd3bd@nixpkgs.nixlore.dev>
In-Reply-To: <143020@nixpkgs.nixlore.dev>
References: <143020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143020/commits/abe3469fd3bd9fd47eb468e456d4e31710d1e388
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/office/zk/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/office/zk/default.nix b/pkgs/applications/office/zk/default.nix
index 025769250a68..a326bf854141 100644
--- a/pkgs/applications/office/zk/default.nix
+++ b/pkgs/applications/office/zk/default.nix
@@ -22,7 +22,7 @@ buildGoModule rec {
 
   preBuild = ''buildFlagsArray+=("-tags" "fts5 icu")'';
 
-  ldflags = [ "-X=main.Build=${version}" "-X=main.Build=${version}" ];
+  ldflags = [ "-s" "-w" "-X=main.Build=${version}" ];
 
   meta = with lib; {
     maintainers = with maintainers; [ pinpox ];
