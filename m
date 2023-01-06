From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] Address review
Date: Fri, 06 Jan 2023 20:50:13 +0000
Message-ID: <209375.patch.090b1f1cfbed@nixpkgs.nixlore.dev>
In-Reply-To: <209375@nixpkgs.nixlore.dev>
References: <209375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209375/commits/090b1f1cfbedf060c96e690ecd64d8250f78b830
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/path/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/lib/path/default.nix b/lib/path/default.nix
index fff12facbff7..ec19f513cfae 100644
--- a/lib/path/default.nix
+++ b/lib/path/default.nix
@@ -175,9 +175,9 @@ in /* No rec! Add dependencies on this file at the top. */ {
   /* Determine the difference between multiple paths, including the longest
     common prefix and the individual suffixes between them
 
-    The input is an attribute set of paths, where the keys are only for naming
-    and can be picked arbitrarily. The returned attribute set contains two
-    attributes:
+    The input is an attribute set of paths, where the keys are only for user
+    convenience and can be chosen arbitrarily. The returned attribute set
+    contains two attributes:
 
     - `commonPrefix`: A path value containing the common prefix between all the
       given paths.
