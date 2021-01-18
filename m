From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] crystal: unbreak
Date: Mon, 18 Jan 2021 09:12:25 +0000
Message-ID: <109716.patch.6cca3152c50b@nixpkgs.nixlore.dev>
In-Reply-To: <109716@nixpkgs.nixlore.dev>
References: <109716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109716/commits/6cca3152c50b6a23b9aaa979021643f27b64a58b
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/crystal/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
index 71feb177cd0f..a04d48dd0e5a 100644
--- a/pkgs/development/compilers/crystal/default.nix
+++ b/pkgs/development/compilers/crystal/default.nix
@@ -174,7 +174,6 @@ let
     };
 
     meta = with lib; {
-      broken = true;
       description = "A compiled language with Ruby like syntax and type inference";
       homepage = "https://crystal-lang.org/";
       license = licenses.asl20;
