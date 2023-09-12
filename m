From: "Isaac Shapira" <isaac.shapira@platonic.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update head.nix
Date: Tue, 12 Sep 2023 21:23:16 +0000
Message-ID: <254825.patch.6c9b05211bf3@nixpkgs.nixlore.dev>
In-Reply-To: <254825@nixpkgs.nixlore.dev>
References: <254825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254825/commits/6c9b05211bf3cb8de39a5cace77581d2c14e3fc1
X-GitHub-Login: Fresheyeball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ghc/head.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/ghc/head.nix b/pkgs/development/compilers/ghc/head.nix
index 951b708381f1..fbe357aecb7f 100644
--- a/pkgs/development/compilers/ghc/head.nix
+++ b/pkgs/development/compilers/ghc/head.nix
@@ -1,5 +1,5 @@
 import ./common-hadrian.nix {
-  version = "9.7.20230527";
-  rev = "69fdbece5f6ca0a718bb9f1fef7b0ab57cf6b664";
-  sha256 = "13rf1d27wdich0kmbds55by9vj3wz0v9clba9p8qpwz7x7wpcjz2";
+  version = "9.7.20230912";
+  rev = "fc86f0e7618c53036b7c5d3b834b9eb811476c3c";
+  sha256 = "1jbnh5nipx2v4fb9gs0i07lnphiafwwc430bgp0nqq6phkvjd6p9";
 }
