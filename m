From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] conftest: return to less ldflags
Date: Thu, 19 Nov 2020 16:32:17 +0000
Message-ID: <104293.patch.5e26fc3f81fb@nixpkgs.nixlore.dev>
In-Reply-To: <104293@nixpkgs.nixlore.dev>
References: <104293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104293/commits/5e26fc3f81fbfbe5d2e01602b7d8d998d4ab5754
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/conftest/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/tools/conftest/default.nix b/pkgs/development/tools/conftest/default.nix
index 1f12afe3f748..c9431993a1f9 100644
--- a/pkgs/development/tools/conftest/default.nix
+++ b/pkgs/development/tools/conftest/default.nix
@@ -17,8 +17,6 @@ buildGoModule rec {
 
   buildFlagsArray = [
     "-ldflags="
-    "-s"
-    "-w"
     "-X github.com/open-policy-agent/conftest/internal/commands.version=${version}"
   ];
 
