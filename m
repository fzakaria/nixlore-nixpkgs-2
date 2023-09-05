From: "Chris Guida" <chrisguida@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clightning: patch clnrest.py shebang
Date: Tue, 05 Sep 2023 23:07:54 +0000
Message-ID: <253539.patch.03cd769df037@nixpkgs.nixlore.dev>
In-Reply-To: <253539@nixpkgs.nixlore.dev>
References: <253539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253539/commits/03cd769df0372c6f2850ea58679b945d89675b79
X-GitHub-Login: chrisguida
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/clightning/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/blockchains/clightning/default.nix b/pkgs/applications/blockchains/clightning/default.nix
index 04db26e825c7e..160f1c245e9bb 100644
--- a/pkgs/applications/blockchains/clightning/default.nix
+++ b/pkgs/applications/blockchains/clightning/default.nix
@@ -44,7 +44,8 @@ stdenv.mkDerivation rec {
       tools/generate-wire.py \
       tools/update-mocks.sh \
       tools/mockup.sh \
-      devtools/sql-rewrite.py
+      devtools/sql-rewrite.py \
+      plugins/clnrest/clnrest.py
   '' else ''
     substituteInPlace external/libwally-core/tools/autogen.sh --replace gsed sed && \
     substituteInPlace external/libwally-core/configure.ac --replace gsed sed
