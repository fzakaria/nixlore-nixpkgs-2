From: "joshvanl" <me@joshvanl.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dapr-cli: Use correct licence (mit -> asl20)
Date: Thu, 30 Mar 2023 15:07:30 +0000
Message-ID: <223919.patch.8b8fa7cd6d81@nixpkgs.nixlore.dev>
In-Reply-To: <223919@nixpkgs.nixlore.dev>
References: <223919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223919/commits/8b8fa7cd6d81b89e47b70b8e7f90f36398e2f648
X-GitHub-Login: JoshVanL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: joshvanl <me@joshvanl.dev>
---
 pkgs/development/tools/dapr/cli/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/dapr/cli/default.nix b/pkgs/development/tools/dapr/cli/default.nix
index 084b14b017f0..46ebf768a61b 100644
--- a/pkgs/development/tools/dapr/cli/default.nix
+++ b/pkgs/development/tools/dapr/cli/default.nix
@@ -37,7 +37,7 @@ buildGoModule rec {
   meta = with lib; {
     description = "A CLI for managing Dapr, the distributed application runtime";
     homepage = "https://dapr.io";
-    license = licenses.mit;
+    license = licenses.asl20;
     maintainers = with maintainers; [ joshvanl lucperkins ];
     mainProgram = "dapr";
   };
