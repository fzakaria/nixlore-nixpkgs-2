From: "IndeedNotJames" <git@indeednotjames.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] caddy: add shell completions for fish
Date: Sun, 19 Feb 2023 16:54:14 +0000
Message-ID: <217184.patch.3a574538ee8e@nixpkgs.nixlore.dev>
In-Reply-To: <217184@nixpkgs.nixlore.dev>
References: <217184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217184/commits/3a574538ee8e600f2bd3498af6cfa883af304894
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/caddy/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/caddy/default.nix b/pkgs/servers/caddy/default.nix
index dfba1d0f4927..9ada37768ad1 100644
--- a/pkgs/servers/caddy/default.nix
+++ b/pkgs/servers/caddy/default.nix
@@ -48,6 +48,7 @@ buildGoModule {
 
     installShellCompletion --cmd metal \
       --bash <($out/bin/caddy completion bash) \
+      --fish <($out/bin/caddy completion fish) \
       --zsh <($out/bin/caddy completion zsh)
   '';
 
