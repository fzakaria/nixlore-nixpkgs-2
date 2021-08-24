From: "Fiona Weber" <git@vidister.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ly: change maintainer to vidister
Date: Tue, 24 Aug 2021 18:13:52 +0000
Message-ID: <135580.patch.c8ec6204fe53@nixpkgs.nixlore.dev>
In-Reply-To: <135580@nixpkgs.nixlore.dev>
References: <135580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135580/commits/c8ec6204fe53cada5c5cc7ba5a210065745e37bd
X-GitHub-Login: unfokus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit changes the package maintainer of ly to vidister. The former maintainer (spacekookie) agreed to hand over maintainership.
---
 maintainers/maintainer-list.nix                   | 6 ++++++
 pkgs/applications/display-managers/ly/default.nix | 2 +-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 8b3059daca48..9af63ce02e26 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -11355,6 +11355,12 @@
     githubId = 335406;
     name = "David Asabina";
   };
+  vidister = {
+    email = "v@vidister.de";
+    github = "vidister";
+    githubId = 11413574;
+    name = "Fiona Weber";
+  };
   vifino = {
     email = "vifino@tty.sh";
     github = "vifino";
diff --git a/pkgs/applications/display-managers/ly/default.nix b/pkgs/applications/display-managers/ly/default.nix
index d36c54189326..f7081bba4fcb 100644
--- a/pkgs/applications/display-managers/ly/default.nix
+++ b/pkgs/applications/display-managers/ly/default.nix
@@ -24,6 +24,6 @@ stdenv.mkDerivation rec {
     description = "TUI display manager";
     license = licenses.wtfpl;
     homepage = "https://github.com/cylgom/ly";
-    maintainers = [ maintainers.spacekookie ];
+    maintainers = [ maintainers.vidister ];
   };
 }
