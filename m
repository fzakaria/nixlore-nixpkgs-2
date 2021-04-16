From: "JonathanILevi" <35940342+JonathanILevi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dmd: mark unbroken
Date: Fri, 16 Apr 2021 17:46:44 +0000
Message-ID: <119647.patch.4baf6a792a28@nixpkgs.nixlore.dev>
In-Reply-To: <119647@nixpkgs.nixlore.dev>
References: <119647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119647/commits/4baf6a792a281aaac65742cd1a75c488067b1383
X-GitHub-Login: JonathanILevi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is building fine locally, tested by myself and @SuperSandro2000 (who had added the broken tag).

Should this be tested on hydra before removing it?  I don't know if that is even possible.
---
 pkgs/development/compilers/dmd/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/compilers/dmd/default.nix b/pkgs/development/compilers/dmd/default.nix
index 51f30dbabdaf..3ae72e5862f7 100644
--- a/pkgs/development/compilers/dmd/default.nix
+++ b/pkgs/development/compilers/dmd/default.nix
@@ -170,6 +170,5 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ ThomasMader lionello ];
     platforms = [ "x86_64-linux" "i686-linux" "x86_64-darwin" ];
     # many tests are failing
-    broken = true;
   };
 }
