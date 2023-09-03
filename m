From: "Ivan Necas" <necasik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gremlin-server: 3.5.2 -> 3.7.0
Date: Sun, 03 Sep 2023 20:46:22 +0000
Message-ID: <253178.patch.82ffb4a6bf77@nixpkgs.nixlore.dev>
In-Reply-To: <253178@nixpkgs.nixlore.dev>
References: <253178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253178/commits/82ffb4a6bf774a134471b02dda72d743e1aa2ae6
X-GitHub-Login: iNecas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/gremlin-server/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/gremlin-server/default.nix b/pkgs/applications/misc/gremlin-server/default.nix
index 70068ec21f882..82b7bf1e9fe03 100644
--- a/pkgs/applications/misc/gremlin-server/default.nix
+++ b/pkgs/applications/misc/gremlin-server/default.nix
@@ -1,10 +1,10 @@
 { fetchzip, lib, stdenv, makeWrapper, openjdk }:
 stdenv.mkDerivation rec {
   pname = "gremlin-server";
-  version = "3.5.2";
+  version = "3.7.0";
   src = fetchzip {
     url = "https://downloads.apache.org/tinkerpop/${version}/apache-tinkerpop-gremlin-server-${version}-bin.zip";
-    sha256 = "sha256-XFI2PQnvIPYjkJhm73TPSpMqH4+/Qv5RxS5iWkfuBg0=";
+    sha256 = "sha256-cS7R7Raz5tkrr5DNeW7jbEYDee2OgE4htTXJRnqXlqI=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
