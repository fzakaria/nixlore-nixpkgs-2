From: =?utf-8?q?Chris_W=C3=B6gi?= <789@c-w.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ErlangR24: fix missing packages
Date: Sat, 15 May 2021 16:55:28 +0000
Message-ID: <123136.patch.b337e8710a81@nixpkgs.nixlore.dev>
In-Reply-To: <123136@nixpkgs.nixlore.dev>
References: <123136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123136/commits/b337e8710a819309cb50baf9a95331e14a9d0402
X-GitHub-Login: cw789
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/beam-packages.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/beam-packages.nix b/pkgs/top-level/beam-packages.nix
index dc338fc683ef..fad829bf03d0 100644
--- a/pkgs/top-level/beam-packages.nix
+++ b/pkgs/top-level/beam-packages.nix
@@ -140,7 +140,8 @@ rec {
   packages = {
     # Packages built with default Erlang version.
     erlang = packagesWith interpreters.erlang;
-
+    
+    erlangR24 = packagesWith interpreters.erlangR24;
     erlangR23 = packagesWith interpreters.erlangR23;
     erlangR22 = packagesWith interpreters.erlangR22;
     erlangR21 = packagesWith interpreters.erlangR21;
