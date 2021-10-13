From: "TiagoDillenburg" <TiagoDillenburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] Set myself as maintainer
Date: Wed, 13 Oct 2021 13:00:17 +0000
Message-ID: <141497.patch.68d15c2c7383@nixpkgs.nixlore.dev>
In-Reply-To: <141497@nixpkgs.nixlore.dev>
References: <141497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141497/commits/68d15c2c7383e71597be24776f9cc42d209a78eb
X-GitHub-Login: tdillenburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix              | 6 ++++++
 pkgs/applications/graphics/nsxiv/default.nix | 1 +
 2 files changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c81d86ca1f67..b45c923df88e 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -12845,5 +12845,11 @@
     github = "mbprtpmnr";
     githubId = 88109321;
   };
+  dillenburg = {
+    name = "Tiago Dillenburg";
+    email = "TiagoDillenburg@users.noreply.github.com";
+    github = "TiagoDillenburg";
+    githubId = 13285472;
+  };
 
 }
diff --git a/pkgs/applications/graphics/nsxiv/default.nix b/pkgs/applications/graphics/nsxiv/default.nix
index 6d65d964fac8..cf5703f7579e 100644
--- a/pkgs/applications/graphics/nsxiv/default.nix
+++ b/pkgs/applications/graphics/nsxiv/default.nix
@@ -25,6 +25,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "Neo Simple X Image Viewer";
     homepage = "https://github.com/nsxiv/nsxiv";
+    maintainers = with maintainers; [ dillenburg ];
     license = licenses.gpl2Plus;
     platforms = platforms.linux;
   };
