From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eval test
Date: Fri, 05 Nov 2021 11:32:10 +0000
Message-ID: <144734.patch.aa4ab8b7cb20@nixpkgs.nixlore.dev>
In-Reply-To: <144734@nixpkgs.nixlore.dev>
References: <144734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144734/commits/aa4ab8b7cb204d2be4a5bc0fac6f35969c5e025d
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/autogen/default.nix | 1 +
 pkgs/tools/text/gawk/default.nix                | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/development/tools/misc/autogen/default.nix b/pkgs/development/tools/misc/autogen/default.nix
index 8f2121c25992..5793b46ec236 100644
--- a/pkgs/development/tools/misc/autogen/default.nix
+++ b/pkgs/development/tools/misc/autogen/default.nix
@@ -50,6 +50,7 @@ stdenv.mkDerivation rec {
   ];
 
   preConfigure = ''
+    # TEST
     export MAN_PAGE_DATE=$(date '+%Y-%m-%d' -d "@$SOURCE_DATE_EPOCH")
   '';
 
diff --git a/pkgs/tools/text/gawk/default.nix b/pkgs/tools/text/gawk/default.nix
index 3eb9ed3000c2..c9e731bf4da6 100644
--- a/pkgs/tools/text/gawk/default.nix
+++ b/pkgs/tools/text/gawk/default.nix
@@ -46,6 +46,7 @@ stdenv.mkDerivation rec {
   inherit doCheck;
 
   postInstall = ''
+    # TEST
     rm "$out"/bin/gawk-*
     ln -s gawk.1 "''${!outputMan}"/share/man/man1/awk.1
   '';
