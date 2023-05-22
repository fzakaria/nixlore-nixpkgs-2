From: "Leonid Belyaev" <belyaev.l@northeastern.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] epub2txt2: init 2.06
Date: Mon, 22 May 2023 03:43:18 +0000
Message-ID: <233342.patch.f1af5ee2675d@nixpkgs.nixlore.dev>
In-Reply-To: <233342@nixpkgs.nixlore.dev>
References: <233342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233342/commits/f1af5ee2675dea3c28337f462d99e71a0da0d4b0
X-GitHub-Login: aeblyve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/epub2txt2/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/text/epub2txt2/default.nix b/pkgs/tools/text/epub2txt2/default.nix
index 3ce0695712f0..b648d706e5fa 100644
--- a/pkgs/tools/text/epub2txt2/default.nix
+++ b/pkgs/tools/text/epub2txt2/default.nix
@@ -16,6 +16,8 @@ stdenv.mkDerivation rec {
    sed -i Makefile -e 's!/usr!!'
   '';
 
+  makeFlags = [ "CC:=$(CC)" ];
+
   meta = {
     description = "A simple command-line utility for Linux, for extracting text from EPUB documents.";
     homepage = "https://github.com/kevinboone/epub2txt2";
