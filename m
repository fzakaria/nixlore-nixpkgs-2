From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "xonotic: fix url"
Date: Wed, 30 Jun 2021 11:14:25 +0000
Message-ID: <128766.patch.36d3a80459e6@nixpkgs.nixlore.dev>
In-Reply-To: <128766@nixpkgs.nixlore.dev>
References: <128766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128766/commits/36d3a80459e65e61d10d25fc33aa9a2d3000e3f6
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 55562f8122757b163889e8af5f02bcce9007e204.
---
 pkgs/games/xonotic/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/xonotic/default.nix b/pkgs/games/xonotic/default.nix
index 19cd1941ddc0..0a5a58885d0f 100644
--- a/pkgs/games/xonotic/default.nix
+++ b/pkgs/games/xonotic/default.nix
@@ -58,8 +58,8 @@ let
     inherit version;
 
     src = fetchurl {
-      url = "https://dl.xonotic.org/xonotic-${version}.zip";
-      sha256 = "sha256-oi9yMPSGxYJbVc/a3XM5nJsPrpjJ4IHdisduygg1mtU=";
+      url = "https://dl.xonotic.org/${pname}-${version}-source.zip";
+      sha256 = "0axxw04fyz6jlfqd0kp7hdrqa0li31sx1pbipf2j5qp9wvqicsay";
     };
 
     nativeBuildInputs = [ unzip ];
