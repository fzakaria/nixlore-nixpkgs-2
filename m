From: "Andreas Bielawski" <brawl@nyanya.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] caddy: Fix shell-completions
Date: Sat, 17 Jun 2023 18:23:09 +0000
Message-ID: <238314.patch.fc8694b5c616@nixpkgs.nixlore.dev>
In-Reply-To: <238314@nixpkgs.nixlore.dev>
References: <238314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238314/commits/fc8694b5c6166d04f6a6a1ea1208260ee25d8235
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f30c131a9e50b10ba7d31a42c355f30645c3a2d1)
---
 pkgs/servers/caddy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/caddy/default.nix b/pkgs/servers/caddy/default.nix
index c4d15b8214c3..4bd159f2c7e4 100644
--- a/pkgs/servers/caddy/default.nix
+++ b/pkgs/servers/caddy/default.nix
@@ -46,7 +46,7 @@ buildGoModule {
     $out/bin/caddy manpage --directory manpages
     installManPage manpages/*
 
-    installShellCompletion --cmd metal \
+    installShellCompletion --cmd caddy \
       --bash <($out/bin/caddy completion bash) \
       --fish <($out/bin/caddy completion fish) \
       --zsh <($out/bin/caddy completion zsh)
