From: "Andreas Bielawski" <brawl@nyanya.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] caddy: Fix shell-completions
Date: Fri, 16 Jun 2023 15:22:31 +0000
Message-ID: <238104.patch.f30c131a9e50@nixpkgs.nixlore.dev>
In-Reply-To: <238104@nixpkgs.nixlore.dev>
References: <238104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238104/commits/f30c131a9e50b10ba7d31a42c355f30645c3a2d1
X-GitHub-Login: Brawl345
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
