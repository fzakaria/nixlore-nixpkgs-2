From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] lib/sources.nix: remove unused binding
Date: Tue, 27 Sep 2022 02:23:52 +0000
Message-ID: <193132.patch.53052c4fb0bd@nixpkgs.nixlore.dev>
In-Reply-To: <193132@nixpkgs.nixlore.dev>
References: <193132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193132/commits/53052c4fb0bd2970c5c1c2e23adf62ac8b6eaf04
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/sources.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/lib/sources.nix b/lib/sources.nix
index 343449d9a603..cec395c9bb18 100644
--- a/lib/sources.nix
+++ b/lib/sources.nix
@@ -4,7 +4,6 @@
 # Tested in lib/tests/sources.sh
 let
   inherit (builtins)
-    hasContext
     match
     readDir
     split
