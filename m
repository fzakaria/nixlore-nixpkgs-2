From: "Philipp Woelfel" <philipp.woelfel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/15] Update pkgs/applications/misc/pdfstudio/default.nix
Date: Sun, 23 Jan 2022 08:00:22 +0000
Message-ID: <156274.patch.de09f80c3633@nixpkgs.nixlore.dev>
In-Reply-To: <156274@nixpkgs.nixlore.dev>
References: <156274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156274/commits/de09f80c3633bc52246699d501605eb30add9bba
X-GitHub-Login: PhilippWoelfel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ivv <41924494+IvarWithoutBones@users.noreply.github.com>
---
 pkgs/applications/misc/pdfstudio/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/pdfstudio/default.nix b/pkgs/applications/misc/pdfstudio/default.nix
index f4c60883ab88..412029ffd358 100644
--- a/pkgs/applications/misc/pdfstudio/default.nix
+++ b/pkgs/applications/misc/pdfstudio/default.nix
@@ -1,6 +1,6 @@
 { program ? "pdfstudioviewer"
 , fetchurl
-, pkgs
+, libgccjit
 , callPackage
 }:
 
