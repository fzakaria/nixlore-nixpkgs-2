From: "meutraa" <paul@lost.host>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] androidStudioPackages.beta: change maintainer to meutraa
Date: Mon, 31 Aug 2020 22:17:25 +0000
Message-ID: <96874.patch.e909c93a293d@nixpkgs.nixlore.dev>
In-Reply-To: <96874@nixpkgs.nixlore.dev>
References: <96874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96874/commits/e909c93a293d5091f1bb2217eb4eabf56a315d12
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/android-studio/common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/android-studio/common.nix b/pkgs/applications/editors/android-studio/common.nix
index f1e680f60e67..605d810b3d9c 100644
--- a/pkgs/applications/editors/android-studio/common.nix
+++ b/pkgs/applications/editors/android-studio/common.nix
@@ -200,7 +200,7 @@ in runCommand
       platforms = [ "x86_64-linux" ];
       maintainers = with maintainers; rec {
         stable = [ meutraa ];
-        beta = [ galagora ];
+        beta = [ meutraa ];
         canary = [ meutraa ];
         dev = canary;
       }."${channel}";
