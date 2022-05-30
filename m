From: "Rick van Schijndel" <rol3517@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] gcl_2_6_13_pre: mark broken for x86_64
Date: Mon, 30 May 2022 20:42:20 +0000
Message-ID: <175520.patch.45e5a43feeac@nixpkgs.nixlore.dev>
In-Reply-To: <175520@nixpkgs.nixlore.dev>
References: <175520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175520/commits/45e5a43feeacdbd080c1ab9ee867850a2eedbd59
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gcl/2.6.13-pre.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/gcl/2.6.13-pre.nix b/pkgs/development/compilers/gcl/2.6.13-pre.nix
index 50efbe5d3c54..844c7bc6706f 100644
--- a/pkgs/development/compilers/gcl/2.6.13-pre.nix
+++ b/pkgs/development/compilers/gcl/2.6.13-pre.nix
@@ -44,6 +44,7 @@ stdenv.mkDerivation {
   hardeningDisable = [ "pic" "bindnow" ];
 
   meta = {
+    broken = stdenv.isx86_64;
     description = "GNU Common Lisp compiler working via GCC";
     maintainers = [ lib.maintainers.raskin ];
     platforms = lib.platforms.linux;
