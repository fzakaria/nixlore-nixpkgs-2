From: "Rick van Schijndel" <rol3517@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hydra-unstable: drop TestMore, which is an alias for `null`
Date: Tue, 10 May 2022 20:49:04 +0000
Message-ID: <172386.patch.359f95ff3958@nixpkgs.nixlore.dev>
In-Reply-To: <172386@nixpkgs.nixlore.dev>
References: <172386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172386/commits/359f95ff3958aeb31e6694e6c043140166427a0e
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/hydra/common.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/tools/misc/hydra/common.nix b/pkgs/development/tools/misc/hydra/common.nix
index 9edafd493ae5..2b0775afc373 100644
--- a/pkgs/development/tools/misc/hydra/common.nix
+++ b/pkgs/development/tools/misc/hydra/common.nix
@@ -81,7 +81,6 @@ let
         TermSizeAny
         TermReadKey
         Test2Harness
-        TestMore
         TestPostgreSQL
         TextDiff
         TextTable
