From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackages.apheleia: 1.2 -> 3.0
Date: Sun, 28 Aug 2022 10:05:37 +0000
Message-ID: <188594.patch.ce67b8f1f888@nixpkgs.nixlore.dev>
In-Reply-To: <188594@nixpkgs.nixlore.dev>
References: <188594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188594/commits/ce67b8f1f88875558913dfef4cd5bf3b04d849a6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs/elisp-packages/apheleia/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/apheleia/default.nix b/pkgs/applications/editors/emacs/elisp-packages/apheleia/default.nix
index e7d673e3391b..bacd502666bc 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/apheleia/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/apheleia/default.nix
@@ -7,13 +7,13 @@
 
 trivialBuild rec {
   pname = "apheleia";
-  version = "1.2";
+  version = "3.0";
 
   src = fetchFromGitHub {
     owner = "raxod502";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-yd9yhQOs0+RB8RKaXnV/kClDm8cO97RkC8yw5b8IKRo=";
+    hash = "sha256-rck7ghnvOf6Q6wKwshQ4Si47omIIzbGtdromszmB+Do=";
   };
 
   buildInputs = [
