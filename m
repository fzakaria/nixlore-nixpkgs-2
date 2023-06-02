From: "Alexander Koval" <kovalidis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Remove useless bashInteractive dependency
Date: Fri, 02 Jun 2023 16:02:09 +0000
Message-ID: <235615.patch.c46274cf4516@nixpkgs.nixlore.dev>
In-Reply-To: <235615@nixpkgs.nixlore.dev>
References: <235615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235615/commits/c46274cf45166e2423fbcb03903c52ad6d4d99ba
X-GitHub-Login: anti-social
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rye/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/tools/rye/default.nix b/pkgs/development/tools/rye/default.nix
index 88b1cc2ea78b..7d1eb3c59714 100644
--- a/pkgs/development/tools/rye/default.nix
+++ b/pkgs/development/tools/rye/default.nix
@@ -1,7 +1,6 @@
 { lib
 , fetchFromGitHub
 , rustPlatform
-, bashInteractive
 , git
 , openssl
 , pkg-config
