From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] broot: remove unused argument
Date: Fri, 30 Apr 2021 23:46:57 +0000
Message-ID: <121338.patch.5499e3951108@nixpkgs.nixlore.dev>
In-Reply-To: <121338@nixpkgs.nixlore.dev>
References: <121338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121338/commits/5499e39511089aaa92b8336d2598c80a188cf395
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/broot/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/misc/broot/default.nix b/pkgs/tools/misc/broot/default.nix
index a5b62e325214..0fa7841074ad 100644
--- a/pkgs/tools/misc/broot/default.nix
+++ b/pkgs/tools/misc/broot/default.nix
@@ -4,7 +4,6 @@
 , fetchCrate
 , installShellFiles
 , makeWrapper
-, coreutils
 , libiconv
 , zlib
 , Security
