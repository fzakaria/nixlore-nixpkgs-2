From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.systems.supported.tier3: add aarch64-darwin
Date: Wed, 06 Oct 2021 15:28:43 +0000
Message-ID: <140768.patch.60d3ef048401@nixpkgs.nixlore.dev>
In-Reply-To: <140768@nixpkgs.nixlore.dev>
References: <140768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140768/commits/60d3ef048401840d0a633c046e293c78fef29cb8
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64-darwin is getting built by hydra
---
 lib/systems/supported.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/lib/systems/supported.nix b/lib/systems/supported.nix
index 60bf30741344..ef429454f046 100644
--- a/lib/systems/supported.nix
+++ b/lib/systems/supported.nix
@@ -16,6 +16,7 @@ rec {
   ];
 
   tier3 = [
+    "aarch64-darwin"
     "armv6l-linux"
     "armv7l-linux"
     "i686-linux"
