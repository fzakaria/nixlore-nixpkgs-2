From: "Forkk" <contact@forkk.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] multimc: add back removal notice
Date: Sat, 19 Feb 2022 21:56:18 +0000
Message-ID: <160960.patch.c93ecc38bde6@nixpkgs.nixlore.dev>
In-Reply-To: <160960@nixpkgs.nixlore.dev>
References: <160960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160960/commits/c93ecc38bde68537ef524ed06e32c2d5c2ba4fdc
X-GitHub-Login: Forkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/aliases.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 449ef9292679..2d177e73c129 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -737,6 +737,7 @@ mapAliases ({
   mpd_clientlib = libmpdclient; # Added 2021-02-11
   mpich2 = mpich; # Added 2018-08-06
   msf = metasploit; # Added 2018-04-25
+  multimc = throw "multimc was removed from nixpkgs; use multimc-bin or polymc instead (see release notes for more information)"; # Added 2022-02-20
   mumble_git = pkgs.mumble; # Added 2019-08-01
   murmur_git = pkgs.murmur; # Added 2019-08-01
   mysql-client = hiPrio mariadb.client;
