From: "Dym Sohin" <re@dym.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typos: html-blackets inside code block
Date: Wed, 04 Oct 2023 18:25:01 +0000
Message-ID: <259043.patch.b2525b29aca8@nixpkgs.nixlore.dev>
In-Reply-To: <259043@nixpkgs.nixlore.dev>
References: <259043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259043/commits/b2525b29aca8c20860818adb51d890af27556a56
X-GitHub-Login: dym-sh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/postgresql.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/databases/postgresql.md b/nixos/modules/services/databases/postgresql.md
index 4d66ee38be42..ca871b0cdb7a 100644
--- a/nixos/modules/services/databases/postgresql.md
+++ b/nixos/modules/services/databases/postgresql.md
@@ -48,7 +48,7 @@ These instructions are also applicable to other versions.
 
 Major PostgreSQL upgrades require a downtime and a few imperative steps to be called. This is the case because
 each major version has some internal changes in the databases' state during major releases. Because of that,
-NixOS places the state into {file}`/var/lib/postgresql/&lt;version&gt;` where each `version`
+NixOS places the state into {file}`/var/lib/postgresql/<version>` where each `version`
 can be obtained like this:
 ```
 $ nix-instantiate --eval -A postgresql_13.psqlSchema
