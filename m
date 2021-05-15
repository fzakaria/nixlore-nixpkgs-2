From: =?utf-8?q?Chris_W=C3=B6gi?= <789@c-w.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ErlangR24: fix whitespace
Date: Sat, 15 May 2021 16:55:29 +0000
Message-ID: <123136.patch.361d89b28fdb@nixpkgs.nixlore.dev>
In-Reply-To: <123136@nixpkgs.nixlore.dev>
References: <123136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123136/commits/361d89b28fdb3afe4138a36a5e643796106783e3
X-GitHub-Login: cw789
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/beam-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/beam-packages.nix b/pkgs/top-level/beam-packages.nix
index fad829bf03d0..688d16072405 100644
--- a/pkgs/top-level/beam-packages.nix
+++ b/pkgs/top-level/beam-packages.nix
@@ -140,7 +140,7 @@ rec {
   packages = {
     # Packages built with default Erlang version.
     erlang = packagesWith interpreters.erlang;
-    
+
     erlangR24 = packagesWith interpreters.erlangR24;
     erlangR23 = packagesWith interpreters.erlangR23;
     erlangR22 = packagesWith interpreters.erlangR22;
