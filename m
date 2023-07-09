From: "Yt" <happysalada@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Update pkgs/development/python-modules/fairseq/default.nix
Date: Sun, 09 Jul 2023 03:22:25 +0000
Message-ID: <242398.patch.f72f36bdc5a1@nixpkgs.nixlore.dev>
In-Reply-To: <242398@nixpkgs.nixlore.dev>
References: <242398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242398/commits/f72f36bdc5a1c81adc5cef38af694fc42ffffe69
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: OTABI Tomoya <tomoya.otabi@gmail.com>
---
 pkgs/development/python-modules/fairseq/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/fairseq/default.nix b/pkgs/development/python-modules/fairseq/default.nix
index 6f294d6656d8..65e18fb62b76 100644
--- a/pkgs/development/python-modules/fairseq/default.nix
+++ b/pkgs/development/python-modules/fairseq/default.nix
@@ -26,7 +26,6 @@
 , expecttest
 , hypothesis
 , pytestCheckHook
-#, apex
 }:
 let
   pname = "fairseq";
