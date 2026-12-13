From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlPackages.anonymizer: 3.3.2 -> 3.4.0
Date: Sun, 13 Dec 2026 13:21:43 +0000
Message-ID: <601852.patch.a30e0b68ccb0@nixpkgs.nixlore.dev>
In-Reply-To: <601852@nixpkgs.nixlore.dev>
References: <601852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601852/commits/a30e0b68ccb08eeb79bdc7b63596495b04db3059
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e3151ce82a03122f38721fad10b502945897abb8)
---
 pkgs/servers/sql/postgresql/ext/anonymizer.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/anonymizer.nix b/pkgs/servers/sql/postgresql/ext/anonymizer.nix
index f88050ce582f..c31ecb48a379 100644
--- a/pkgs/servers/sql/postgresql/ext/anonymizer.nix
+++ b/pkgs/servers/sql/postgresql/ext/anonymizer.nix
@@ -12,18 +12,18 @@
 
 buildPgrxExtension (finalAttrs: {
   pname = "postgresql_anonymizer";
-  version = "3.3.2";
+  version = "3.4.0";
 
   src = fetchFromGitLab {
     owner = "dalibo";
     repo = "postgresql_anonymizer";
     tag = finalAttrs.version;
-    hash = "sha256-5HvqQKdE/VhbtQCUJhUo/Ztkuw21xT/0hbd2Y2Ajdc0=";
+    hash = "sha256-Vqf6uPt4eCyxu2ABvo/EjY8U7ZGHOKX4N+Zz5C0oLEI=";
   };
 
   inherit postgresql;
   cargo-pgrx = cargo-pgrx_0_19_0;
-  cargoHash = "sha256-pPe9zYWH3ihTyRXz2EKR/c6l0bwdCZZyOqVZz6Sw2qw=";
+  cargoHash = "sha256-Hp84CjENkWfqZqZZbln3DPvzwJtbMUg2iaN5Fey+/I8=";
 
   # Tries to copy extension into postgresql's store path.
   doCheck = false;
