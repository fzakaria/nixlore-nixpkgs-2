From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opensmalltalk-vm: convert buildFlags to a list
Date: Thu, 22 Jun 2023 23:35:38 +0000
Message-ID: <239265.patch.6990430cf61b@nixpkgs.nixlore.dev>
In-Reply-To: <239265@nixpkgs.nixlore.dev>
References: <239265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239265/commits/6990430cf61ba8526b47715e901944aef6a403bf
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/opensmalltalk-vm/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/opensmalltalk-vm/default.nix b/pkgs/development/compilers/opensmalltalk-vm/default.nix
index 3ee6953ba4de..a049e3e8abec 100644
--- a/pkgs/development/compilers/opensmalltalk-vm/default.nix
+++ b/pkgs/development/compilers/opensmalltalk-vm/default.nix
@@ -71,7 +71,7 @@ let
 
       configureFlags = [ "--with-scriptname=${scriptName}" ] ++ configureFlags;
 
-      buildFlags = "all";
+      buildFlags = [ "all" ];
 
       enableParallelBuilding = true;
 
