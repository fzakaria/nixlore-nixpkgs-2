From: "Lev" <3114081+ldub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] whitespace
Date: Sat, 25 Mar 2023 22:17:56 +0000
Message-ID: <223144.patch.088ffff4c8aa@nixpkgs.nixlore.dev>
In-Reply-To: <223144@nixpkgs.nixlore.dev>
References: <223144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223144/commits/088ffff4c8aa8b87e2ad4b3dd3a4677a3af064bf
X-GitHub-Login: ldub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/trivial-builders/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
index 9958b425279f..d329de749c10 100644
--- a/pkgs/build-support/trivial-builders/default.nix
+++ b/pkgs/build-support/trivial-builders/default.nix
@@ -361,6 +361,7 @@ rec {
         ''
         else checkPhase;
     };
+
   /*
     Similar to writeShellApplication but runs the provided text through argbash
     to generate an options parser before using writeShellApplication under the hood.
