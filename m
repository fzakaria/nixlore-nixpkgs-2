From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gnome.sushi: Enable more codecs
Date: Wed, 24 Nov 2021 21:36:08 +0000
Message-ID: <147301.patch.1eef408bf208@nixpkgs.nixlore.dev>
In-Reply-To: <147301@nixpkgs.nixlore.dev>
References: <147301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147301/commits/1eef408bf20853bf345e52345142c94a2224d3c8
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f9212df975949c4a42fd53a4c691faf6eb8b09db)
---
 pkgs/desktops/gnome/core/sushi/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/desktops/gnome/core/sushi/default.nix b/pkgs/desktops/gnome/core/sushi/default.nix
index 82ef5edb776d..00ac8e40aad0 100644
--- a/pkgs/desktops/gnome/core/sushi/default.nix
+++ b/pkgs/desktops/gnome/core/sushi/default.nix
@@ -55,6 +55,8 @@ stdenv.mkDerivation rec {
     gst_all_1.gstreamer
     gst_all_1.gst-plugins-base
     gst_all_1.gst-plugins-good
+    gst_all_1.gst-plugins-bad
+    gst_all_1.gst-plugins-ugly
   ];
 
   # See https://github.com/NixOS/nixpkgs/issues/31168
