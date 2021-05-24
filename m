From: "netcrns" <jason.wing@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] postgresqlPackages.pg_rational: remove `pg_rational` alias
Date: Mon, 24 May 2021 12:41:29 +0000
Message-ID: <124257.patch.6dc30e1a1070@nixpkgs.nixlore.dev>
In-Reply-To: <124257@nixpkgs.nixlore.dev>
References: <124257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124257/commits/6dc30e1a1070608ca777d8208b04aa8785765b44
X-GitHub-Login: netcrns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/aliases.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 13be1e3aca25..8c5a5b01c3f4 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -603,7 +603,6 @@ mapAliases ({
   cstore_fdw = postgresqlPackages.cstore_fdw;
   pg_hll = postgresqlPackages.pg_hll;
   pg_cron = postgresqlPackages.pg_cron;
-  pg_rational = postgresqlPackages.pg_rational;
   pg_topn = postgresqlPackages.pg_topn;
   pinentry_curses = pinentry-curses; # added 2019-10-14
   pinentry_emacs = pinentry-emacs; # added 2019-10-14
