From: "kvtb" <76634406+kvtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs.self -> pkgs.self-lang
Date: Tue, 16 Mar 2021 12:46:29 +0000
Message-ID: <116516.patch.c35e89fa5811@nixpkgs.nixlore.dev>
In-Reply-To: <116516@nixpkgs.nixlore.dev>
References: <116516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116516/commits/c35e89fa581148561515c5c45c81a24a90fb16dd
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8e433b92423c..bfe26650d6ce 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11702,7 +11702,7 @@ in
 
   scheme48 = callPackage ../development/interpreters/scheme48 { };
 
-  self = pkgsi686Linux.callPackage ../development/interpreters/self { };
+  self-lang = pkgsi686Linux.callPackage ../development/interpreters/self { };
 
   spark = callPackage ../applications/networking/cluster/spark { };
 
