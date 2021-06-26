From: "*Kim Zick" <k@9k1.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/zsh: change default prompt theme to 'suse'
Date: Sat, 26 Jun 2021 11:15:03 +0000
Message-ID: <128183.patch.fbbaa4d40f73@nixpkgs.nixlore.dev>
In-Reply-To: <128183@nixpkgs.nixlore.dev>
References: <128183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128183/commits/fbbaa4d40f73a5350671f286b07ab3dc58f07321
X-GitHub-Login: rummik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This resolves a long-standing issue caused by the 'walters' theme setting `RPS1`.  See #38535 for discussion details.
---
 nixos/modules/programs/zsh/zsh.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/zsh/zsh.nix b/nixos/modules/programs/zsh/zsh.nix
index 049a315c7622..48638fda28da 100644
--- a/nixos/modules/programs/zsh/zsh.nix
+++ b/nixos/modules/programs/zsh/zsh.nix
@@ -91,7 +91,7 @@ in
           # before setting your PS1 and etc. Otherwise this will likely to interact with
           # your ~/.zshrc configuration in unexpected ways as the default prompt sets
           # a lot of different prompt variables.
-          autoload -U promptinit && promptinit && prompt walters && setopt prompt_sp
+          autoload -U promptinit && promptinit && prompt suse && setopt prompt_sp
         '';
         description = ''
           Shell script code used to initialise the zsh prompt.
