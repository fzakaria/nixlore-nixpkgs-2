From: "ghostbuster91" <ghostbuster91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Add ability to use a different branch for tree-sitter grammars definitions
Date: Thu, 18 May 2023 14:54:16 +0000
Message-ID: <232633.patch.75ead0ee9c02@nixpkgs.nixlore.dev>
In-Reply-To: <232633@nixpkgs.nixlore.dev>
References: <232633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232633/commits/75ead0ee9c028c337f7a9cd349c5b32919e8ec2a
X-GitHub-Login: ghostbuster91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tree-sitter/grammars/tree-sitter-c.json       |  8 ++++----
 .../tree-sitter/grammars/tree-sitter-cuda.json    |  8 ++++----
 .../tree-sitter/grammars/tree-sitter-dart.json    |  8 ++++----
 .../tree-sitter/grammars/tree-sitter-glsl.json    |  8 ++++----
 .../tree-sitter/grammars/tree-sitter-scala.json   |  8 ++++----
 .../tree-sitter/grammars/tree-sitter-sql.json     |  8 ++++----
 .../tools/parsing/tree-sitter/update.nix          |  1 +
 .../tools/parsing/tree-sitter/update_impl.py      | 15 ++++++++++-----
 8 files changed, 35 insertions(+), 29 deletions(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-c.json b/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-c.json
index 81720d4bae33..bac7aeb259e8 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-c.json
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-c.json
@@ -1,9 +1,9 @@
 {
   "url": "https://github.com/tree-sitter/tree-sitter-c",
-  "rev": "424d0145efb0a87927269ab47709f98a564f8c4f",
-  "date": "2023-05-16T21:37:52+02:00",
-  "path": "/nix/store/5a4vk0il946xv8z9k0fv2j35r6ncfxpn-tree-sitter-c",
-  "sha256": "14jnwpphsnkynq7i9a7jxvl6dwkyig0lzanhgcibprjfqw8ilgvj",
+  "rev": "a015709e7d1bb4f823a2fc53175e0cbee96c1c3e",
+  "date": "2023-05-22T07:31:22+02:00",
+  "path": "/nix/store/mrl2pdg4jxn4hcyz6lpsnl47m0fxqwl8-tree-sitter-c",
+  "sha256": "086cz0ky1f0ds14v9m8nif57cil9ssvqym8c51la7qv4329dgs5b",
   "fetchLFS": false,
   "fetchSubmodules": false,
   "deepClone": false,
diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-cuda.json b/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-cuda.json
index d89df6588c58..922e565f138d 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-cuda.json
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-cuda.json
@@ -1,9 +1,9 @@
 {
   "url": "https://github.com/thehamsta/tree-sitter-cuda",
-  "rev": "a27cb7b9d105c43205fa899f49bc0cc4cf399484",
-  "date": "2023-05-10T17:30:11+02:00",
-  "path": "/nix/store/mhsrib6mf19d36kv9qbc7x0z3mbq95l4-tree-sitter-cuda",
-  "sha256": "1577ld60zw76z283yijrm9zira8bfpg8nyajfxl8q03rn6xbyy9r",
+  "rev": "9c20a3120c405db9efda9349cd005c29f2aace3c",
+  "date": "2023-05-22T10:54:56+02:00",
+  "path": "/nix/store/zzix5y046a7vj6s16cdkp0v2fhfr24fq-tree-sitter-cuda",
+  "sha256": "0z9va82k7n8rlnk6g9q52sxaw2lcb05arl3l5dqmji5s53sq5q1c",
   "fetchLFS": false,
   "fetchSubmodules": false,
   "deepClone": false,
diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-dart.json b/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-dart.json
index e37fb4765a3b..5df6aaa2e7cd 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-dart.json
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-dart.json
@@ -1,9 +1,9 @@
 {
   "url": "https://github.com/usernobody14/tree-sitter-dart",
-  "rev": "d56cc088de91d5a7ef7ec46b5a5ab4aa3fe82409",
-  "date": "2023-05-15T20:25:05-06:00",
-  "path": "/nix/store/2ck1s94hb2ffm6n3f7kfdmhn8m0czm40-tree-sitter-dart",
-  "sha256": "105q2jsh88ykd57j5nqp7lv8nxz63qpasvs90kyz2xxm0bf6y0cs",
+  "rev": "1a525edd89026cc6f0a954b4718ce20fd7e45b15",
+  "date": "2023-05-23T15:35:37-06:00",
+  "path": "/nix/store/kv98km1sar3gxlzi3inyqln7i9701wgi-tree-sitter-dart",
+  "sha256": "0i2d6khh7gv48fpnc0f550gyxpzm328b8065sri7lhab0rjf17ai",
   "fetchLFS": false,
   "fetchSubmodules": false,
   "deepClone": false,
diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-glsl.json b/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-glsl.json
index c94f2ec7ec2e..44551e6c1178 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-glsl.json
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-glsl.json
@@ -1,9 +1,9 @@
 {
   "url": "https://github.com/thehamsta/tree-sitter-glsl",
-  "rev": "7a005091d3896dab80f34d8dba58935ad7ad6353",
-  "date": "2023-05-17T08:45:20+02:00",
-  "path": "/nix/store/25f7vhw6lqmwzxmq2wk66n7ix58rcigd-tree-sitter-glsl",
-  "sha256": "1ihqxfa5qdr3sg3hak1pvl54lx6a2g8wcz183cyw9ncsfw4mph9g",
+  "rev": "190c86e633e6a6dfdb8a96f8b8460e347ff93f1c",
+  "date": "2023-05-20T13:31:53+02:00",
+  "path": "/nix/store/hj5f27mzk311bbjb448azsw2wwrax171-tree-sitter-glsl",
+  "sha256": "0ag7w0cp22253hzlm9017fsxmryhn8b8m0vrpsmh5kd05xss413k",
   "fetchLFS": false,
   "fetchSubmodules": false,
   "deepClone": false,
diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-scala.json b/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-scala.json
index 3319ecfda341..d07e41339fb2 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-scala.json
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-scala.json
@@ -1,9 +1,9 @@
 {
   "url": "https://github.com/tree-sitter/tree-sitter-scala",
-  "rev": "918f0fb948405181707a1772cab639f2d278d384",
-  "date": "2023-01-05T16:03:13-05:00",
-  "path": "/nix/store/38yd5q5d19fdry4icmq5fqz0kkmz3xi3-tree-sitter-scala",
-  "sha256": "0ffcx6lrpvg56wci0a4crk58as8hs8aljrqsim2kqbb171mc4wzy",
+  "rev": "5aefc0ae4c174fa74d6e973faefa28692e081954",
+  "date": "2023-05-23T22:52:07-04:00",
+  "path": "/nix/store/2gag459nfdm3c0p1a79wj9m3mnpzqn83-tree-sitter-scala",
+  "sha256": "064hch4v9pkl2ylkb6imfxz0a5dfl6rc37m76rxcdzmiwcr7fmfw",
   "fetchLFS": false,
   "fetchSubmodules": false,
   "deepClone": false,
diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-sql.json b/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-sql.json
index 0cc5b4c0127b..96a535935986 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-sql.json
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-sql.json
@@ -1,9 +1,9 @@
 {
   "url": "https://github.com/derekstride/tree-sitter-sql",
-  "rev": "ea9ed488823c9a5641254009eb929866050988bc",
-  "date": "2023-05-15T23:17:35+02:00",
-  "path": "/nix/store/rrsipi6gc7ymbqj8f8rkzas3dgp9h8hr-tree-sitter-sql",
-  "sha256": "1xw6j5brdhnjqgn6vd86d5640nr64vi4b3rrmnnv2p7fsb7zbmwl",
+  "rev": "63a6bad6d4ca2192cf252e10db73627414546732",
+  "date": "2023-05-23T15:22:05+00:00",
+  "path": "/nix/store/wkbdy34zr3ccs0pf0is1xc5223k3riai-tree-sitter-sql",
+  "sha256": "1g7ldcvwmw5rp97i12drcr26b8biczpphhgl08c4gack787sxgrk",
   "fetchLFS": false,
   "fetchSubmodules": false,
   "deepClone": false,
diff --git a/pkgs/development/tools/parsing/tree-sitter/update.nix b/pkgs/development/tools/parsing/tree-sitter/update.nix
index 49c0d2866612..3499ed076494 100644
--- a/pkgs/development/tools/parsing/tree-sitter/update.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/update.nix
@@ -141,6 +141,7 @@ let
     "tree-sitter-sql" = {
       orga = "derekstride";
       repo = "tree-sitter-sql";
+      branch = "gh-pages";
     };
     "tree-sitter-vim" = {
       orga = "vigoux";
diff --git a/pkgs/development/tools/parsing/tree-sitter/update_impl.py b/pkgs/development/tools/parsing/tree-sitter/update_impl.py
index db470617ed9c..a53e1ee62c36 100644
--- a/pkgs/development/tools/parsing/tree-sitter/update_impl.py
+++ b/pkgs/development/tools/parsing/tree-sitter/update_impl.py
@@ -3,7 +3,7 @@ import json
 import subprocess as sub
 import os
 import sys
-from typing import Iterator, Any, Literal, TypedDict
+from typing import Iterator, Any, Literal, TypedDict, Optional
 from tempfile import NamedTemporaryFile
 
 debug: bool = True if os.environ.get("DEBUG", False) else False
@@ -106,9 +106,13 @@ def fetchRepo() -> None:
             release: str
             match curl_result(out):
                 case "not found":
-                    # github sometimes returns an empty list even tough there are releases
-                    log(f"uh-oh, latest for {orga}/{repo} is not there, using HEAD")
-                    release = "HEAD"
+                    if "branch" in jsonArg:
+                        branch = jsonArg.get("branch")
+                        release = f"refs/heads/{branch}"
+                    else:
+                        # github sometimes returns an empty list even tough there are releases
+                        log(f"uh-oh, latest for {orga}/{repo} is not there, using HEAD")
+                        release = "HEAD"
                 case {"tag_name": tag_name}:
                     release = tag_name
                 case _:
@@ -171,7 +175,8 @@ Grammar = TypedDict(
     {
         "nixRepoAttrName": str,
         "orga": str,
-        "repo": str
+        "repo": str,
+        "branch": Optional[str]
     }
 )
 
