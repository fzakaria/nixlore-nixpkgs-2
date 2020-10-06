From: "Cmdv" <vincent@cmdv.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell-language-server: c476992f43 -> 93a3b53b6c
Date: Tue, 06 Oct 2020 12:41:23 +0000
Message-ID: <99723.patch.65e683f9194e@nixpkgs.nixlore.dev>
In-Reply-To: <99723@nixpkgs.nixlore.dev>
References: <99723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99723/commits/65e683f9194e406c553f43ff62fa8aeccc8cb065
X-GitHub-Login: Cmdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/haskell/haskell-language-server/default.nix       | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/haskell/haskell-language-server/default.nix b/pkgs/development/tools/haskell/haskell-language-server/default.nix
index 10cfa57f9147..787e921b1d38 100644
--- a/pkgs/development/tools/haskell/haskell-language-server/default.nix
+++ b/pkgs/development/tools/haskell/haskell-language-server/default.nix
@@ -11,11 +11,11 @@
 }:
 mkDerivation {
   pname = "haskell-language-server";
-  version = "0.4.0.0";
+  version = "0.5.0.0";
   src = fetchgit {
     url = "https://github.com/haskell/haskell-language-server.git";
-    sha256 = "1fh9k9b3880m6ql4i10yn2yanskk9xhrakrrddqvainhcf2ik8hl";
-    rev = "c4576992f443a9abe48ffcfa0e2d2b9bce15d7ae";
+    sha256 = "0dxhxm0fnvkxhkxwjjqa80y5whw2bmynxlhmkw4fa2bj7m09whvl";
+    rev = "93a3b53b6cb0a1bb7451b1e072b0621ef1346eb7;
     fetchSubmodules = true;
   };
   isLibrary = true;
