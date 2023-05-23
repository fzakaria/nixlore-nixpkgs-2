From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] lib/filesystem.nix: Update top comment
Date: Tue, 23 May 2023 07:32:51 +0000
Message-ID: <233560.patch.b183dcf76821@nixpkgs.nixlore.dev>
In-Reply-To: <233560@nixpkgs.nixlore.dev>
References: <233560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233560/commits/b183dcf7682101cbdf27253bb4ee8377d6213461
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Robert Hensing <robert@roberthensing.nl>
(cherry picked from commit 378bf1a6192a5d46ceb7e07af7be1d37b93b47c7)
---
 lib/filesystem.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/lib/filesystem.nix b/lib/filesystem.nix
index 37b60e4fe11e..4860d4d02a77 100644
--- a/lib/filesystem.nix
+++ b/lib/filesystem.nix
@@ -1,6 +1,8 @@
-# Functions for copying sources to the Nix store.
+# Functions for querying information about the filesystem
+# without copying any files to the Nix store.
 { lib }:
 
+# Tested in lib/tests/filesystem.sh
 let
   inherit (builtins)
     readDir
