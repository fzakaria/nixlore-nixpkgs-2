From: "luis de siqueira" <luis@pleme.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] add ruby_2_4 with bad hash
Date: Fri, 22 Apr 2022 00:07:44 +0000
Message-ID: <169657.patch.1614b0e217fb@nixpkgs.nixlore.dev>
In-Reply-To: <169657@nixpkgs.nixlore.dev>
References: <169657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169657/commits/1614b0e217fbbcbb356977606ee7c44c07b07c2e
X-GitHub-Login: drzln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/ruby/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
index d66ba3b8e050..07cd5077ce8d 100644
--- a/pkgs/development/interpreters/ruby/default.nix
+++ b/pkgs/development/interpreters/ruby/default.nix
@@ -312,7 +312,7 @@ in
 {
   ruby_2_4 = generic {
     version = rubyVersion "2" "4" "4" "";
-    sha256 = "042xrdk7hsv4072bayz3f8ffqh61i8zlhvck10nfshllq063n877";
+    sha256 = "sha256-JU8cGnnkzIFNHnMgvFvdmV3FfghyfTCnZ2ZGGanIrlo=";
   };
   ruby_2_7 = generic {
     version = rubyVersion "2" "7" "6" "";
