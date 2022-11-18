From: "Nicolas Jeannerod" <niols@niols.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update nixos/tests/all-tests.nix
Date: Fri, 18 Nov 2022 23:57:57 +0000
Message-ID: <201828.patch.bb9c433426fa@nixpkgs.nixlore.dev>
In-Reply-To: <201828@nixpkgs.nixlore.dev>
References: <201828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201828/commits/bb9c433426faafe913d3f21ba33ff6d675568a5f
X-GitHub-Login: Niols
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Manuel Bärenz <programming@manuelbaerenz.de>
---
 nixos/tests/all-tests.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 0337315421ea..6e1851ae57ce 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1041,7 +1041,7 @@ in {
   tika = runTest ./tika.nix;
   timescaledb = handleTest ./timescaledb.nix {};
   timezone = handleTest ./timezone.nix {};
-  timidity = handleTest ./timidity {};
+  timidity = handleTestOn ["aarch64-linux" "x86_64-linux"] ./timidity {};
   tinc = handleTest ./tinc {};
   tinydns = handleTest ./tinydns.nix {};
   tinyproxy = handleTest ./tinyproxy.nix {};
