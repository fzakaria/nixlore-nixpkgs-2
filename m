From: "Piper McCorkle" <contact@piperswe.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] flyctl: fix indentation
Date: Thu, 18 Aug 2022 09:04:29 +0000
Message-ID: <187247.patch.6ff0b472f7fa@nixpkgs.nixlore.dev>
In-Reply-To: <187247@nixpkgs.nixlore.dev>
References: <187247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187247/commits/6ff0b472f7fad88777b31c85a3c539101553858a
X-GitHub-Login: piperswe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Stanisław Pitucha <viraptor@gmail.com>
---
 pkgs/development/web/flyctl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/web/flyctl/default.nix b/pkgs/development/web/flyctl/default.nix
index 430621059893..495f946fe267 100644
--- a/pkgs/development/web/flyctl/default.nix
+++ b/pkgs/development/web/flyctl/default.nix
@@ -42,7 +42,7 @@ buildGoModule rec {
       --bash <($out/bin/flyctl completion bash) \
       --fish <($out/bin/flyctl completion fish) \
       --zsh <($out/bin/flyctl completion zsh)
-     ln -s $out/bin/flyctl $out/bin/fly
+    ln -s $out/bin/flyctl $out/bin/fly
   '';
 
   passthru.tests.version = testers.testVersion {
