From: "midchildan" <git@midchildan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] fixup! webkitgtk: build MiniBrowser
Date: Mon, 07 Jun 2021 17:38:12 +0000
Message-ID: <126101.patch.f08fcc9c26b8@nixpkgs.nixlore.dev>
In-Reply-To: <126101@nixpkgs.nixlore.dev>
References: <126101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126101/commits/f08fcc9c26b84e77516ed2bc92c07376dc4fa0ee
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/webkitgtk/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/webkitgtk/default.nix b/pkgs/development/libraries/webkitgtk/default.nix
index dd3ee2203917..b40cd7d41d3f 100644
--- a/pkgs/development/libraries/webkitgtk/default.nix
+++ b/pkgs/development/libraries/webkitgtk/default.nix
@@ -250,6 +250,7 @@ stdenv.mkDerivation rec {
   '';
 
   postFixup = ''
+    # needed for TLS and multimedia functionality
     wrapGApp $out/libexec/webkit2gtk/MiniBrowser --argv0 MiniBrowser
   '';
 
