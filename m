From: "Alexander Bantyev" <balsoft@balsoft.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 51/58] tracebox: stdenv -> gcc10Stdenv
Date: Sat, 28 May 2022 19:06:39 +0000
Message-ID: <175177.patch.17cca50520f1@nixpkgs.nixlore.dev>
In-Reply-To: <175177@nixpkgs.nixlore.dev>
References: <175177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175177/commits/17cca50520f19e793ff1a9cb962193c21f4d277b
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0a349b2997e9..95ca27df027b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11035,7 +11035,7 @@ with pkgs;
 
   traceroute = callPackage ../tools/networking/traceroute { };
 
-  tracebox = callPackage ../tools/networking/tracebox { };
+  tracebox = callPackage ../tools/networking/tracebox { stdenv = gcc10StdenvCompat; };
 
   tracee = callPackage ../tools/security/tracee { };
 
