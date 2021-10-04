From: "Aaron Janse" <aaron@ajanse.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310: 3.10.0rc1 -> 3.10.0
Date: Mon, 04 Oct 2021 23:51:51 +0000
Message-ID: <140546.patch.3825de59b3d2@nixpkgs.nixlore.dev>
In-Reply-To: <140546@nixpkgs.nixlore.dev>
References: <140546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140546/commits/3825de59b3d2eb4294165b16fe0f24616fa36f41
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/python/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
index 73b8912027bf..5fdbacf63552 100644
--- a/pkgs/development/interpreters/python/default.nix
+++ b/pkgs/development/interpreters/python/default.nix
@@ -198,9 +198,9 @@ in {
       major = "3";
       minor = "10";
       patch = "0";
-      suffix = "rc1";
+      suffix = "";
     };
-    sha256 = "0f76q6rsvbvrzcnsp0k7sp555krrgvjpcd09l1rybl4249ln2w3r";
+    sha256 = "sha256-Wpn456ahGnuYtOdeDRMD04MsraVTQGj2nHtiIqexsAI=";
     inherit (darwin) configd;
     inherit passthruFun;
   };
