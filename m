From: "Aidan Gauland" <aidalgol@fastmail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nixos/nextcloud: Fix typo
Date: Mon, 02 May 2022 09:44:36 +0000
Message-ID: <171220.patch.9ab021e7423a@nixpkgs.nixlore.dev>
In-Reply-To: <171220@nixpkgs.nixlore.dev>
References: <171220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171220/commits/9ab021e7423a982e6ff55cffa716b51252a7ab15
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"Will" was spelt "wil".
---
 nixos/modules/services/web-apps/nextcloud.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index 7d875b1b7759..aec66acede1b 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -272,7 +272,7 @@ in {
       uiClashWarning = ''
         <warning>
           <para>Setting this option will prevent changing this via the
-          Nextcloud UI, but it wil still appear editable in the UI.</para>
+          Nextcloud UI, but it will still appear editable in the UI.</para>
         </warning>
         '';
     in {
