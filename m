From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] solfege: build manpages
Date: Tue, 23 Aug 2022 22:01:27 +0000
Message-ID: <188094.patch.83323ac11d0b@nixpkgs.nixlore.dev>
In-Reply-To: <188094@nixpkgs.nixlore.dev>
References: <188094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188094/commits/83323ac11d0bea54053d3e96536b3c2798750f16
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/solfege/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/misc/solfege/default.nix b/pkgs/misc/solfege/default.nix
index c7ff33ec26d1..a40cc6fd3383 100644
--- a/pkgs/misc/solfege/default.nix
+++ b/pkgs/misc/solfege/default.nix
@@ -2,7 +2,7 @@
 , buildPythonApplication, pycairo, pygobject3
 , gobject-introspection, gtk3, librsvg
 , alsa-utils, timidity, mpg123, vorbis-tools, csound, lilypond
-, automake, autoconf
+, automake, autoconf, txt2man
 }:
 
 buildPythonApplication rec {
@@ -33,6 +33,7 @@ buildPythonApplication rec {
     gettext
     pkg-config
     texinfo
+    txt2man
 
     # https://github.com/NixOS/nixpkgs/issues/56943#issuecomment-1131643663
     gobject-introspection
