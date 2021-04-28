From: "Valentin Gagarin" <valentin@fricklerhandwerk.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] add stable anchor
Date: Wed, 28 Apr 2021 12:10:23 +0000
Message-ID: <121015.patch.b7b86c4f548d@nixpkgs.nixlore.dev>
In-Reply-To: <121015@nixpkgs.nixlore.dev>
References: <121015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121015/commits/b7b86c4f548d8c127902406c7c51d6922c2cff81
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jan Tojnar <jtojnar@gmail.com>
---
 doc/stdenv/stdenv.chapter.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
index 7ca9ee3ff76d..4597f9d16278 100644
--- a/doc/stdenv/stdenv.chapter.md
+++ b/doc/stdenv/stdenv.chapter.md
@@ -953,7 +953,7 @@ The [generic builder][generic-builder] populates `PATH` from inputs of the deriv
 
 [generic-builder]: https://github.com/NixOS/nixpkgs/blob/19d4f7dc485f74109bd66ef74231285ff797a823/pkgs/stdenv/generic/builder.sh
 
-#### Invocation
+#### Invocation {#patch-shebangs.sh-invocation}
 
 Multiple paths can be specified.
 
