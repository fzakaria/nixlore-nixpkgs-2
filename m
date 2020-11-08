From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] brotli: add myself as maintainer
Date: Sun, 08 Nov 2020 12:47:19 +0000
Message-ID: <103129.patch.073f8b7a9986@nixpkgs.nixlore.dev>
In-Reply-To: <103129@nixpkgs.nixlore.dev>
References: <103129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103129/commits/073f8b7a9986fff84c1d55607cd5dfd96e24217c
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/compression/brotli/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/compression/brotli/default.nix b/pkgs/tools/compression/brotli/default.nix
index 7e04d05516a3..f4f0ac41563a 100644
--- a/pkgs/tools/compression/brotli/default.nix
+++ b/pkgs/tools/compression/brotli/default.nix
@@ -69,7 +69,7 @@ stdenv.mkDerivation rec {
       '';
 
     license = licenses.mit;
-    maintainers = [ ];
+    maintainers = with maintainers; [ freezeboy ];
     platforms = platforms.all;
   };
 }
