From: "luis de siqueira" <luis@pleme.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] add ruby_2_4 with good hash
Date: Fri, 22 Apr 2022 00:07:45 +0000
Message-ID: <169657.patch.15652df96afe@nixpkgs.nixlore.dev>
In-Reply-To: <169657@nixpkgs.nixlore.dev>
References: <169657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169657/commits/15652df96afe2d9beac5d87fc9eb7200313fa25d
X-GitHub-Login: drzln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/ruby/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
index 07cd5077ce8d..8d63e3d9cc67 100644
--- a/pkgs/development/interpreters/ruby/default.nix
+++ b/pkgs/development/interpreters/ruby/default.nix
@@ -314,6 +314,7 @@ in
     version = rubyVersion "2" "4" "4" "";
     sha256 = "sha256-JU8cGnnkzIFNHnMgvFvdmV3FfghyfTCnZ2ZGGanIrlo=";
   };
+
   ruby_2_7 = generic {
     version = rubyVersion "2" "7" "6" "";
     sha256 = "042xrdk7hsv4072bayz3f8ffqh61i8zlhvck10nfshllq063n877";
