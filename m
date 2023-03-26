From: "Paul Prechtel" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] leanify: mark darwin as broken
Date: Sun, 26 Mar 2023 21:00:13 +0000
Message-ID: <223300.patch.3f977c13dd35@nixpkgs.nixlore.dev>
In-Reply-To: <223300@nixpkgs.nixlore.dev>
References: <223300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223300/commits/3f977c13dd35ad9729c237addc5f9d67898023ed
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/pull/223300#discussion_r1148651152

Co-authored-by: Weijia Wang <9713184+wegank@users.noreply.github.com>
---
 pkgs/tools/misc/leanify/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/misc/leanify/default.nix b/pkgs/tools/misc/leanify/default.nix
index d4f8d30aebb8..f478e426e9e7 100644
--- a/pkgs/tools/misc/leanify/default.nix
+++ b/pkgs/tools/misc/leanify/default.nix
@@ -35,5 +35,6 @@ stdenv.mkDerivation rec {
     license = licenses.mit;
     maintainers = [ maintainers.mynacol ];
     platforms = platforms.all;
+    broken = stdenv.isDarwin;
   };
 }
