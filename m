From: "ilkecan" <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vim-vint: set meta.mainProgram
Date: Wed, 27 Jul 2022 21:41:52 +0000
Message-ID: <183155.patch.814b2041cec0@nixpkgs.nixlore.dev>
In-Reply-To: <183155@nixpkgs.nixlore.dev>
References: <183155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183155/commits/814b2041cec0131593d80d0476951ff61186e3fe
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/vim-vint/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/vim-vint/default.nix b/pkgs/development/tools/vim-vint/default.nix
index a6d28b36bffd..5d48a7a3babe 100644
--- a/pkgs/development/tools/vim-vint/default.nix
+++ b/pkgs/development/tools/vim-vint/default.nix
@@ -27,6 +27,7 @@ buildPythonApplication rec {
     description = "Fast and Highly Extensible Vim script Language Lint implemented by Python";
     homepage = "https://github.com/Kuniwak/vint";
     license = licenses.mit;
+    mainProgram = "vint";
     maintainers = with maintainers; [ andsild ];
     platforms = platforms.all;
   };
