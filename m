From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/tools/jira-cli-go/default.nix
Date: Wed, 18 May 2022 01:36:07 +0000
Message-ID: <173440.patch.bb49701db87b@nixpkgs.nixlore.dev>
In-Reply-To: <173440@nixpkgs.nixlore.dev>
References: <173440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173440/commits/bb49701db87b43393fe773fcb418177e433a6741
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/jira-cli-go/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/jira-cli-go/default.nix b/pkgs/development/tools/jira-cli-go/default.nix
index a6503bede433..75640ddf33f8 100644
--- a/pkgs/development/tools/jira-cli-go/default.nix
+++ b/pkgs/development/tools/jira-cli-go/default.nix
@@ -31,8 +31,8 @@ buildGoModule rec {
   nativeBuildInputs = [ installShellFiles ];
   postInstall = ''
     installShellCompletion --cmd jira \
-    --bash <($out/bin/jira completion bash) \
-    --zsh <($out/bin/jira completion zsh)
+      --bash <($out/bin/jira completion bash) \
+      --zsh <($out/bin/jira completion zsh)
   '';
 
   meta = with lib; {
