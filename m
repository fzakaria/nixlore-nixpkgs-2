From: =?utf-8?q?Marcus_M=C3=BCller?= <25648755+M-arcus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update aliases.nix with node 20 aliases
Date: Fri, 09 Jun 2023 07:17:21 +0000
Message-ID: <236796.patch.4872ec1c4d79@nixpkgs.nixlore.dev>
In-Reply-To: <236796@nixpkgs.nixlore.dev>
References: <236796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236796/commits/4872ec1c4d7980d0d1eb39b76643734fa31f6e08
X-GitHub-Login: M-arcus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/aliases.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index f4b9a0acc667..f35121f1d95c 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1162,6 +1162,8 @@ mapAliases ({
   nodejs-slim-16_x = nodejs-slim_16; # Added 2022-11-06
   nodejs-18_x = nodejs_18; # Added 2022-11-06
   nodejs-slim-18_x = nodejs-slim_18; # Added 2022-11-06
+  nodejs-20_x = nodejs_20; # Added 2023-06-09
+  nodejs-slim-20_x = nodejs-slim_20; # Added 2023-06-09
   nologin = throw "'nologin' has been renamed to/replaced by 'shadow'"; # Converted to throw 2022-02-22
   nomad_1_1 = throw "nomad_1_1 has been removed because it's outdated. Use a a newer version instead"; # Added 2022-05-22
   nordic-polar = throw "nordic-polar was removed on 2021-05-27, now integrated in nordic"; # Added 2021-05-27
