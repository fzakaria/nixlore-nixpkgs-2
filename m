From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdeApplications.kaccounts-integration: unbreak derivation
Date: Sun, 03 Jan 2021 20:22:52 +0000
Message-ID: <108345.patch.0a922750bd77@nixpkgs.nixlore.dev>
In-Reply-To: <108345@nixpkgs.nixlore.dev>
References: <108345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108345/commits/0a922750bd77c648a803443ab281a7cd60ceac8a
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/kde/kaccounts-integration.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/kde/kaccounts-integration.nix b/pkgs/applications/kde/kaccounts-integration.nix
index 9ad1b05dd926..ef69f564f128 100644
--- a/pkgs/applications/kde/kaccounts-integration.nix
+++ b/pkgs/applications/kde/kaccounts-integration.nix
@@ -1,7 +1,7 @@
 { mkDerivation, lib, extra-cmake-modules, kdoctools, kcmutils, kcoreaddons, kwallet, accounts-qt, signond }:
 
 mkDerivation {
-  name = "kaccounts-integration";
+  pname = "kaccounts-integration";
   meta = with lib; {
     homepage = "https://community.kde.org/KTp/Setting_up_KAccounts";
     description = "Online accounts integration";
