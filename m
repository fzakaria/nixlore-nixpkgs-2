From: "Evgeny Zemtsov" <eze@resoptima.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackages.lsp-bridge: 20230607.135 -> 20230929.1113
Date: Thu, 15 Jun 2023 12:53:09 +0000
Message-ID: <237926.patch.01fea56541bd@nixpkgs.nixlore.dev>
In-Reply-To: <237926@nixpkgs.nixlore.dev>
References: <237926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237926/commits/01fea56541bdfeaf14be3c7dc01e17e4bb7768fd
X-GitHub-Login: ezemtsov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../elisp-packages/manual-packages/lsp-bridge/default.nix   | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lsp-bridge/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lsp-bridge/default.nix
index ae7eb76ee719..b26c1eec97f2 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lsp-bridge/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lsp-bridge/default.nix
@@ -17,7 +17,7 @@
 }:
 
 let
-  rev = "6f93deb32ebb3799dfedd896a17a0428a9b461bb";
+  rev = "a3d67c80eb4a3f4ed17d6a4e90f142b8c22ae7ee";
   python = python3.withPackages (ps: with ps; [
     epc
     orjson
@@ -27,13 +27,13 @@ let
 in
 melpaBuild {
   pname = "lsp-bridge";
-  version = "20230607.135"; # 1:35 UTC
+  version = "20230929.1113"; # 11:13 UTC
 
   src = fetchFromGitHub {
     owner = "manateelazycat";
     repo = "lsp-bridge";
     inherit rev;
-    hash = "sha256-4AKKsU+yuLA9qv6mhYPpjBJ8wrbGPMuzN98JXcVPAHg=";
+    hash = "sha256:10ryn6a6f3akphzwf66c3xlqlxd7k5g0703j45aza3j376g6fd03";
   };
 
   commit = rev;
