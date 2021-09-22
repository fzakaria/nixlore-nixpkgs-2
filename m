From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/cntr: fix mispelled maintainer attribute name
Date: Wed, 22 Sep 2021 10:37:33 +0000
Message-ID: <138926.patch.6283c9b645e8@nixpkgs.nixlore.dev>
In-Reply-To: <138926@nixpkgs.nixlore.dev>
References: <138926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138926/commits/6283c9b645e8c93b2587c314cef84f5ed63c2666
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/cntr.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/cntr.nix b/nixos/tests/cntr.nix
index 8cffd97459d0..668470756209 100644
--- a/nixos/tests/cntr.nix
+++ b/nixos/tests/cntr.nix
@@ -9,7 +9,7 @@ let
     makeTest {
       name = "cntr-${backend}";
 
-      meta = { maintainers = with lib.maintainers; [ srk mic92 ]; };
+      meta = { maintainers = with lib.maintainers; [ sorki mic92 ]; };
 
       nodes = {
         ${backend} = { pkgs, ... }: {
