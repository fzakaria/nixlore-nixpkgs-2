From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rss2email test: fix name
Date: Sat, 05 Jun 2021 22:51:03 +0000
Message-ID: <125863.patch.a415e97c6f64@nixpkgs.nixlore.dev>
In-Reply-To: <125863@nixpkgs.nixlore.dev>
References: <125863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125863/commits/a415e97c6f643be29705b6022328e612ad9eba0d
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/rss2email.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/rss2email.nix b/nixos/tests/rss2email.nix
index d62207a417b8..f32326feb50f 100644
--- a/nixos/tests/rss2email.nix
+++ b/nixos/tests/rss2email.nix
@@ -1,5 +1,5 @@
 import ./make-test-python.nix {
-  name = "opensmtpd";
+  name = "rss2email";
 
   nodes = {
     server = { pkgs, ... }: {
