From: "hsjobeki" <hsjobeki+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] improves: comprehensiveness
Date: Thu, 23 Feb 2023 09:40:38 +0000
Message-ID: <217818.patch.09ee6241b555@nixpkgs.nixlore.dev>
In-Reply-To: <217818@nixpkgs.nixlore.dev>
References: <217818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217818/commits/09ee6241b55545d44011ae97fd48c9f46567db03
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/debug.nix | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/lib/debug.nix b/lib/debug.nix
index 9ec0169e66e2..35ca4c7dfb20 100644
--- a/lib/debug.nix
+++ b/lib/debug.nix
@@ -188,17 +188,12 @@ rec {
      - result
        - The actual `result` of the test
 
-     Denoting the attribute name of the failing
-     test and its expected and actual results.
-
      Used for regression testing of the functions in lib; see
-     tests.nix for an example.
+     tests.nix for more examples.
 
-     > Important: In general only `tests` having names starting with
-     "test" are run.
+     Important: Only attributes that start with `test` are executed.
 
-     - Add attr { tests = ["testName"]; } to run tests from list only.
-     - If `tests` in not specififed all tests will be evaluated.
+     - If you want to run only a subset of the tests add the attribute `tests = ["testName"];`
 
     Example:
 
