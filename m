From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] json-glib: remove unnecessary gobject-introspection from buildInputs
Date: Tue, 03 Jan 2023 22:57:12 +0000
Message-ID: <208945.patch.39cfb6bce11a@nixpkgs.nixlore.dev>
In-Reply-To: <208945@nixpkgs.nixlore.dev>
References: <208945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208945/commits/39cfb6bce11aeb9370daa6859577beca72d61d3c
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since #200337, it is propagated from nativeBuildInputs.
---
 pkgs/development/libraries/json-glib/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/libraries/json-glib/default.nix b/pkgs/development/libraries/json-glib/default.nix
index 9885384e00e1..efac3690851e 100644
--- a/pkgs/development/libraries/json-glib/default.nix
+++ b/pkgs/development/libraries/json-glib/default.nix
@@ -49,8 +49,6 @@ stdenv.mkDerivation rec {
     fixDarwinDylibNames
   ];
 
-  buildInputs = [ gobject-introspection ];
-
   propagatedBuildInputs = [
     glib
   ];
