From: "Shyim" <github@shyim.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php: enable sysvsem by default
Date: Sat, 01 Oct 2022 14:58:46 +0000
Message-ID: <193921.patch.6350f1b106e4@nixpkgs.nixlore.dev>
In-Reply-To: <193921@nixpkgs.nixlore.dev>
References: <193921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193921/commits/6350f1b106e441761a12bb23acf3350dda3446de
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/php/8.0.nix | 1 +
 pkgs/development/interpreters/php/8.1.nix | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/development/interpreters/php/8.0.nix b/pkgs/development/interpreters/php/8.0.nix
index 877bc17298ee..c58c79415d40 100644
--- a/pkgs/development/interpreters/php/8.0.nix
+++ b/pkgs/development/interpreters/php/8.0.nix
@@ -42,6 +42,7 @@ base.withExtensions ({ all, ... }: with all; ([
   sockets
   soap
   sodium
+  sysvsem
   sqlite3
   tokenizer
   xmlreader
diff --git a/pkgs/development/interpreters/php/8.1.nix b/pkgs/development/interpreters/php/8.1.nix
index 233706a436f0..aa190bc3866c 100644
--- a/pkgs/development/interpreters/php/8.1.nix
+++ b/pkgs/development/interpreters/php/8.1.nix
@@ -42,6 +42,7 @@ base.withExtensions ({ all, ... }: with all; ([
   sockets
   soap
   sodium
+  sysvsem
   sqlite3
   tokenizer
   xmlreader
