From: "Evgeny Zemtsov" <eze@resoptima.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/applications/audio/iconnconfig/default.nix
Date: Sun, 04 Oct 2020 22:49:21 +0000
Message-ID: <99598.patch.553cf9640681@nixpkgs.nixlore.dev>
In-Reply-To: <99598@nixpkgs.nixlore.dev>
References: <99598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99598/commits/553cf96406810fe9dd99947202c543b29c155a2f
X-GitHub-Login: ezemtsov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/audio/iconnconfig/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/iconnconfig/default.nix b/pkgs/applications/audio/iconnconfig/default.nix
index 2ef16448389b..737f687857f4 100644
--- a/pkgs/applications/audio/iconnconfig/default.nix
+++ b/pkgs/applications/audio/iconnconfig/default.nix
@@ -7,7 +7,7 @@
 }:
 
 mkDerivation rec {
-  pname = "IConnConfig";
+  pname = "iconnconfig";
   version = "0.5.2-beta";
   src = fetchgit {
     url = "https://codeberg.org/dehnhardt/IConnConfig";
