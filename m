From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/version-management/gitea/default.nix
Date: Thu, 04 May 2023 19:43:33 +0000
Message-ID: <229959.patch.6645307a41f2@nixpkgs.nixlore.dev>
In-Reply-To: <229959@nixpkgs.nixlore.dev>
References: <229959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229959/commits/6645307a41f22a8e113643b56d39c451b2b27430
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/gitea/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/gitea/default.nix b/pkgs/applications/version-management/gitea/default.nix
index 2f5d97b1e8ea..fabf0907b369 100644
--- a/pkgs/applications/version-management/gitea/default.nix
+++ b/pkgs/applications/version-management/gitea/default.nix
@@ -23,7 +23,7 @@ buildGoModule rec {
 
   # not fetching directly from the git repo, because that lacks several vendor files for the web UI
   src = fetchurl {
-    url = "https://dl.gitea.io/gitea/${version}/gitea-src-${version}.tar.gz";
+    url = "https://dl.gitea.com/gitea/${version}/gitea-src-${version}.tar.gz";
     hash = "sha256-rSvBeSnJ356Yba7tZXg0S11ZRzYmF3xnOl4ZUJ8XQYw=";
   };
 
