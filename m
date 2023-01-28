From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.tensorflow-io: link the hash computation example
Date: Sat, 28 Jan 2023 19:40:48 +0000
Message-ID: <213214.patch.ddce85b289a5@nixpkgs.nixlore.dev>
In-Reply-To: <213214@nixpkgs.nixlore.dev>
References: <213214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213214/commits/ddce85b289a50226413f4ea5480781d626658ca8
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tensorflow-io/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/tensorflow-io/default.nix b/pkgs/development/python-modules/tensorflow-io/default.nix
index 09b0f474f273..dff2566bb24c 100644
--- a/pkgs/development/python-modules/tensorflow-io/default.nix
+++ b/pkgs/development/python-modules/tensorflow-io/default.nix
@@ -23,6 +23,7 @@ let
     postPatch =
       let
         rulesPython.oldRef = "aa96a691d3a8177f3215b14b0edc9641787abaaa30363a080165d06ab65e1161";
+        # Cf. https://github.com/bazelbuild/rules_python/blob/82c8f0a084c35dafc381725c195597910cbab218/.github/workflows/workspace_snippet.sh#L9
         rulesPython.newRef = "8c15896f6686beb5c631a4459a3aa8392daccaab805ea899c9d14215074b60ef";
         rulesPython.oldUrl = "https://github.com/bazelbuild/rules_python/releases/download/0.0.1/rules_python-0.0.1.tar.gz";
         rulesPython.newUrl = "https://github.com/bazelbuild/rules_python/archive/refs/tags/0.17.3.tar.gz";
