From: "shanemikel" <6720672+shanemikel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Remove maintainer from `tools/typesetting/htmldoc`
Date: Tue, 28 Mar 2023 08:37:37 +0000
Message-ID: <223527.patch.c8613122a080@nixpkgs.nixlore.dev>
In-Reply-To: <223527@nixpkgs.nixlore.dev>
References: <223527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223527/commits/c8613122a080456ae6a134cdaed2464a7faad309
X-GitHub-Login: shanemikel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/htmldoc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/typesetting/htmldoc/default.nix b/pkgs/tools/typesetting/htmldoc/default.nix
index c3e5c66ba56f..911d3eba87e9 100644
--- a/pkgs/tools/typesetting/htmldoc/default.nix
+++ b/pkgs/tools/typesetting/htmldoc/default.nix
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
     homepage    = "https://michaelrsweet.github.io/htmldoc";
     changelog   = "https://github.com/michaelrsweet/htmldoc/releases/tag/v${version}";
     license     = licenses.gpl2Only;
-    maintainers = with maintainers; [ shanemikel ];
+    maintainers = with maintainers; [ ];
     platforms   = platforms.unix;
 
     longDescription = ''
