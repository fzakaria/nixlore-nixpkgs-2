From: "Hadrien Caron" <hadrien.caron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] emacs.pkgs.control-lock: Address PR comments
Date: Thu, 31 Mar 2022 02:53:24 +0000
Message-ID: <166520.patch.6e5da5c9d4d3@nixpkgs.nixlore.dev>
In-Reply-To: <166520@nixpkgs.nixlore.dev>
References: <166520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166520/commits/6e5da5c9d4d33c11c999d8aa1b8a0d4c682bef81
X-GitHub-Login: hadriencaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs/elisp-packages/control-lock/default.nix     | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/control-lock/default.nix b/pkgs/applications/editors/emacs/elisp-packages/control-lock/default.nix
index 881799e20517..82ea42aa2b83 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/control-lock/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/control-lock/default.nix
@@ -4,8 +4,8 @@ stdenv.mkDerivation {
   name = "control-lock";
 
   src = fetchurl {
-    url = "http://emacswiki.org/emacs/download/control-lock.el";
-    sha256 = "1vjpiagiy581qy2ljkbp0w12gvdqzx2lg0778z93262jf55ycai4";
+    url = "https://github.com/emacsmirror/emacswiki.org/blob/185fdc34fb1e02b43759ad933d3ee5646b0e78f8/control-lock.el";
+    sha256 = "1b5xcgq2r565pr1c14dwrmn1fl05p56infapa5pqvajv2kpfla7h";
   };
 
   dontUnpack = true;
