From: "boogewooge" <56923667+boogewooge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/dendrite: maybe correct editorconfig issue
Date: Sun, 15 May 2022 10:15:07 +0000
Message-ID: <173131.patch.0999f730f73c@nixpkgs.nixlore.dev>
In-Reply-To: <173131@nixpkgs.nixlore.dev>
References: <173131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173131/commits/0999f730f73c67f33ac24c23288f2817f5d39788
X-GitHub-Login: boogewooge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/dendrite.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/dendrite.nix b/nixos/modules/services/misc/dendrite.nix
index 3ddfeac658f1..0043fcc64d0f 100644
--- a/nixos/modules/services/misc/dendrite.nix
+++ b/nixos/modules/services/misc/dendrite.nix
@@ -115,7 +115,7 @@ in
             description = ''
               Global database connection pool, for postgresql monolith deployments only.
               If this is set, you can omit all the other database connection strings.
-              For postgresql polylith or SQLite deployments, you must configure those instead of this one. 
+              For postgresql polylith or SQLite deployments, you must configure those instead of this one.
             '';
           };
         };
