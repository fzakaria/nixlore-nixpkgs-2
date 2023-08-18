From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anki: remove pip from anki-build-python
Date: Fri, 18 Aug 2023 23:41:25 +0000
Message-ID: <250059.patch.6a89fda4def2@nixpkgs.nixlore.dev>
In-Reply-To: <250059@nixpkgs.nixlore.dev>
References: <250059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250059/commits/6a89fda4def23b7886c84c468403333043bdc9e0
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/anki/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/games/anki/default.nix b/pkgs/games/anki/default.nix
index 299897afda49..fd8d29ee1b39 100644
--- a/pkgs/games/anki/default.nix
+++ b/pkgs/games/anki/default.nix
@@ -46,7 +46,6 @@ let
   };
 
   anki-build-python = python3.withPackages (ps: with ps; [
-    pip
     mypy-protobuf
   ]);
 
