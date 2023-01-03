From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] libsoup: remove unnecessary gobject-introspection from buildInputs
Date: Tue, 03 Jan 2023 22:57:13 +0000
Message-ID: <208945.patch.2432db936a8d@nixpkgs.nixlore.dev>
In-Reply-To: <208945@nixpkgs.nixlore.dev>
References: <208945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208945/commits/2432db936a8d00e28d69235c751a85f42788adc3
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since #200337, it is propagated from nativeBuildInputs.
---
 pkgs/development/libraries/libsoup/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/libraries/libsoup/default.nix b/pkgs/development/libraries/libsoup/default.nix
index df753b55b08c..91b4a42d54ed 100644
--- a/pkgs/development/libraries/libsoup/default.nix
+++ b/pkgs/development/libraries/libsoup/default.nix
@@ -42,7 +42,6 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    gobject-introspection
     sqlite
     libpsl
     glib.out
