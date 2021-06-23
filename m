From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] 4ti2: add myself to maintainers
Date: Wed, 23 Jun 2021 13:40:20 +0000
Message-ID: <127905.patch.68dd7bca1bb5@nixpkgs.nixlore.dev>
In-Reply-To: <127905@nixpkgs.nixlore.dev>
References: <127905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127905/commits/68dd7bca1bb53a02be74c4715094b8cccb8bf986
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/4ti2/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/science/math/4ti2/default.nix b/pkgs/applications/science/math/4ti2/default.nix
index a7f2d6ff5933..bb6a89385ce0 100644
--- a/pkgs/applications/science/math/4ti2/default.nix
+++ b/pkgs/applications/science/math/4ti2/default.nix
@@ -32,6 +32,7 @@ stdenv.mkDerivation rec{
     homepage = "https://4ti2.github.io/";
     description = "A software package for algebraic, geometric and combinatorial problems on linear spaces";
     license = with licenses; [ gpl2Plus ];
+    maintainers = with maintainers; [ AndersonTorres ];
     platforms = platforms.all;
   };
 }
