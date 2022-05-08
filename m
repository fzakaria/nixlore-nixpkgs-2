From: "Alex Eyre" <alexeeyre@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nimbo: change maintainer @alex-eyre to @alexeyre
Date: Sun, 08 May 2022 08:01:36 +0000
Message-ID: <172039.patch.f18b66dd983f@nixpkgs.nixlore.dev>
In-Reply-To: <172039@nixpkgs.nixlore.dev>
References: <172039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172039/commits/f18b66dd983f88e552fcd2b069284fe4cd0217b2
X-GitHub-Login: ahldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/nimbo/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/nimbo/default.nix b/pkgs/applications/misc/nimbo/default.nix
index 8af9d1471a08..5ad86eeccd44 100644
--- a/pkgs/applications/misc/nimbo/default.nix
+++ b/pkgs/applications/misc/nimbo/default.nix
@@ -52,6 +52,6 @@ python3.pkgs.buildPythonApplication rec {
     description = "Run machine learning jobs on AWS with a single command";
     homepage = "https://github.com/nimbo-sh/nimbo";
     license = licenses.bsl11;
-    maintainers = with maintainers; [ alex-eyre noreferences ];
+    maintainers = with maintainers; [ alexeyre noreferences ];
   };
 }
