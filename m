From: "Tom Payne" <tom@tompayne.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update zinit meta information to match source
Date: Fri, 17 Dec 2021 17:34:37 +0000
Message-ID: <151107.patch.26927f75e4ae@nixpkgs.nixlore.dev>
In-Reply-To: <151107@nixpkgs.nixlore.dev>
References: <151107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151107/commits/26927f75e4ae4860c10f0d2ccfd7b6f59e12a9f7
X-GitHub-Login: tapayne88
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/zsh/zinit/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/shells/zsh/zinit/default.nix b/pkgs/shells/zsh/zinit/default.nix
index 126ed8e67c61..9946d7d0c3a5 100644
--- a/pkgs/shells/zsh/zinit/default.nix
+++ b/pkgs/shells/zsh/zinit/default.nix
@@ -34,7 +34,7 @@ stdenvNoCC.mkDerivation rec {
   #TODO:doc output
 
   meta = with lib; {
-    homepage = "https://github.com/zdharma/zinit";
+    homepage = "https://github.com/zdharma-continuum/zinit";
     description = "Flexible zsh plugin manager";
     license = licenses.mit;
     maintainers = with maintainers; [ pasqui23 sei40kr ];
