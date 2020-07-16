From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ugrep: update deps
Date: Thu, 16 Jul 2020 19:27:12 +0000
Message-ID: <93296.patch.1e5f6f2970b7@nixpkgs.nixlore.dev>
In-Reply-To: <93296@nixpkgs.nixlore.dev>
References: <93296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93296/commits/1e5f6f2970b75da39f126a99ba843c24f16f083a
X-GitHub-Login: numkem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/ugrep/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/text/ugrep/default.nix b/pkgs/tools/text/ugrep/default.nix
index 2ba650a3a00f..9702cc928359 100644
--- a/pkgs/tools/text/ugrep/default.nix
+++ b/pkgs/tools/text/ugrep/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchFromGitHub, boost, bzip2, lzma, lz4, pcre2, zlib }:
+{ stdenv, fetchFromGitHub, boost, bzip2, lz4, pcre2, xz, zlib }:
 
 stdenv.mkDerivation rec {
   pname = "ugrep";
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
     sha256 = "16nr7zq4l2si9pfckfinbqnv94hw51z2qcbygc9x81jbjlvg3003";
   };
 
-  buildInputs = [ boost bzip2 lzma lz4 pcre2 zlib ];
+  buildInputs = [ boost bzip2 lz4 pcre2 xz zlib ];
 
   meta = with stdenv.lib; {
     description = "Ultra fast grep with interactive query UI";
