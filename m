From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpExtensions.amqp: 2.2.0 -> 2.3.0
Date: Sun, 13 Dec 2026 05:05:29 +0000
Message-ID: <601687.patch.36ef939c032f@nixpkgs.nixlore.dev>
In-Reply-To: <601687@nixpkgs.nixlore.dev>
References: <601687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601687/commits/36ef939c032fc79f550893fc5346d4d6efaf386b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/amqp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/php-packages/amqp/default.nix b/pkgs/development/php-packages/amqp/default.nix
index 480a994254fb..2de2f849ccb9 100644
--- a/pkgs/development/php-packages/amqp/default.nix
+++ b/pkgs/development/php-packages/amqp/default.nix
@@ -8,13 +8,13 @@
 
 buildPecl (finalAttrs: {
   pname = "amqp";
-  version = "2.2.0";
+  version = "2.3.0";
 
   src = fetchFromGitHub {
     owner = "php-amqp";
     repo = "php-amqp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HgwuQWxJFno24yo26qM30Qb8s3L9mYVntvMxC2MYxTk=";
+    hash = "sha256-domsiwS5teMayeNqYfLNaAH84RtesQZzvgG90aRt4jE=";
   };
 
   buildInputs = [ rabbitmq-c ];
