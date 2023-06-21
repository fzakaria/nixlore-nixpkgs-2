From: "Konecho" <45135096+Konecho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nb: add fish shell completion
Date: Wed, 21 Jun 2023 09:30:24 +0000
Message-ID: <238925.patch.d81e489e7903@nixpkgs.nixlore.dev>
In-Reply-To: <238925@nixpkgs.nixlore.dev>
References: <238925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238925/commits/d81e489e7903061b975bbc0380e9053ee85b353e
X-GitHub-Login: Konecho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/nb/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/nb/default.nix b/pkgs/tools/misc/nb/default.nix
index 6824563b35f3..c01a8084a41b 100644
--- a/pkgs/tools/misc/nb/default.nix
+++ b/pkgs/tools/misc/nb/default.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
   '';
 
   postInstall = ''
-    installShellCompletion etc/nb-completion.{bash,zsh}
+    installShellCompletion --cmd nb etc/nb-completion.{bash,zsh,fish}
   '';
 
   meta = with lib; {
