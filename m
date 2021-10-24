From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] mautrix-telegram: fix eval
Date: Sun, 24 Oct 2021 09:53:39 +0000
Message-ID: <142728.patch.3100e48e86cb@nixpkgs.nixlore.dev>
In-Reply-To: <142728@nixpkgs.nixlore.dev>
References: <142728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142728/commits/3100e48e86cb68b291e47306819208c0ab48bb1e
X-GitHub-Login: kreativmonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mautrix-telegram/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/mautrix-telegram/default.nix b/pkgs/servers/mautrix-telegram/default.nix
index b2dd5f4a97c4..ebf87d95b671 100644
--- a/pkgs/servers/mautrix-telegram/default.nix
+++ b/pkgs/servers/mautrix-telegram/default.nix
@@ -60,7 +60,7 @@ in with python.pkgs; buildPythonPackage rec {
     pillow
     lxml
     setuptools
-    prometheus-client
+    prometheus_client
   ] ++ lib.optionals withE2BE [
     asyncpg
     python-olm
