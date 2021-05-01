From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/development/tools/efm-langserver/default.nix
Date: Sat, 01 May 2021 10:59:52 +0000
Message-ID: <121384.patch.75c3a68e2269@nixpkgs.nixlore.dev>
In-Reply-To: <121384@nixpkgs.nixlore.dev>
References: <121384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121384/commits/75c3a68e2269e869aea40942468d133c2336dd4d
X-GitHub-Login: Philipp-M
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/efm-langserver/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/tools/efm-langserver/default.nix b/pkgs/development/tools/efm-langserver/default.nix
index 34de6d889448..f42ae929af18 100644
--- a/pkgs/development/tools/efm-langserver/default.nix
+++ b/pkgs/development/tools/efm-langserver/default.nix
@@ -19,6 +19,5 @@ buildGoModule rec {
     maintainers = with maintainers; [ Philipp-M ];
     homepage = "https://github.com/mattn/efm-langserver";
     license = licenses.mit;
-    platforms = platforms.linux ++ platforms.darwin;
   };
 }
