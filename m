From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nextcloud24: 24.0.10 -> 24.0.11
Date: Sun, 26 Mar 2023 06:29:08 +0000
Message-ID: <223206.patch.81ae3d55b601@nixpkgs.nixlore.dev>
In-Reply-To: <223206@nixpkgs.nixlore.dev>
References: <223206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223206/commits/81ae3d55b60146a5c4fbd69d4ac931c3c6c28639
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/nextcloud/server/compare/v24.0.10...v24.0.11
(cherry picked from commit f9bf71d5f1eef470c8c932058f5c879e113090f4)
---
 pkgs/servers/nextcloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
index 908832ce37df..ef85bd89efd2 100644
--- a/pkgs/servers/nextcloud/default.nix
+++ b/pkgs/servers/nextcloud/default.nix
@@ -52,8 +52,8 @@ in {
   '';
 
   nextcloud24 = generic {
-    version = "24.0.10";
-    sha256 = "sha256-B6+0gO9wn39BpcR0IsIuMa81DH8TWuDOlTZR9O1qRbk=";
+    version = "24.0.11";
+    sha256 = "sha256-ipsg4rulhRnatEW9VwUJLvOEtX5ZiK7MXK3AU8Q9qIo=";
   };
 
   nextcloud25 = generic {
