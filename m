From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] kdeconnect-kde: remove obsolete patch
Date: Fri, 25 Dec 2020 11:23:54 +0000
Message-ID: <107570.patch.0ed2d3b23f7e@nixpkgs.nixlore.dev>
In-Reply-To: <107570@nixpkgs.nixlore.dev>
References: <107570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107570/commits/0ed2d3b23f7eb752af760a7a6aa81f7c54977565
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/kde/kdeconnect-kde.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/applications/kde/kdeconnect-kde.nix b/pkgs/applications/kde/kdeconnect-kde.nix
index 83e54d1fa80c..da2d1db5c791 100644
--- a/pkgs/applications/kde/kdeconnect-kde.nix
+++ b/pkgs/applications/kde/kdeconnect-kde.nix
@@ -28,14 +28,6 @@
 mkDerivation {
   name = "kdeconnect-kde";
 
-  patches = [
-    # https://invent.kde.org/network/kdeconnect-kde/-/merge_requests/328
-    (fetchpatch {
-      url = "https://invent.kde.org/network/kdeconnect-kde/-/commit/6101ef3ad07d865958d58a3d2736f5536f1c5719.diff";
-      sha256 = "17mr7k13226vzcgxlmfs6q2mdc5j7vwp4iri9apmh6xlf6r591ac";
-    })
-  ];
-
   buildInputs = [
     kcmutils
     kconfigwidgets
