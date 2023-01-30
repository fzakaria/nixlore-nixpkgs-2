From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/61] talon-bin -> talon
Date: Mon, 30 Jan 2023 10:01:56 +0000
Message-ID: <213532.patch.a71ecdf07190@nixpkgs.nixlore.dev>
In-Reply-To: <213532@nixpkgs.nixlore.dev>
References: <213532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213532/commits/a71ecdf071900847b9faea5be1dc6eaf262863b0
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 936bc648e9ae..dbcba6546213 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12215,7 +12215,7 @@ with pkgs;
   inherit (callPackages ../applications/networking/taler { })
     taler-exchange taler-merchant;
 
-  talon-bin = callPackage ../applications/accessibility/talon/talon-bin.nix { };
+  talon = callPackage ../applications/accessibility/talon/default.nix { };
 
   tandoor-recipes = callPackage ../applications/misc/tandoor-recipes { };
 
