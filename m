From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 48/57] nixos/tests/installed-tests: Fix maintainers
Date: Mon, 04 Jul 2022 02:13:27 +0000
Message-ID: <180071.patch.27ffd3e81f60@nixpkgs.nixlore.dev>
In-Reply-To: <180071@nixpkgs.nixlore.dev>
References: <180071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180071/commits/27ffd3e81f6024e563fe3325b4bb1be7654d067f
X-GitHub-Login: andrew-hoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/installed-tests/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/installed-tests/default.nix b/nixos/tests/installed-tests/default.nix
index c6fb37cfe584..8dcb46a277fa 100644
--- a/nixos/tests/installed-tests/default.nix
+++ b/nixos/tests/installed-tests/default.nix
@@ -40,7 +40,7 @@ let
           name = tested.name;
 
           meta = {
-            maintainers = tested.meta.maintainers;
+            maintainers = tested.meta.maintainers or [];
           };
 
           nodes.machine = { ... }: {
