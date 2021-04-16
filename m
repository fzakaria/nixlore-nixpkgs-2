From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] nixos/nextcloud: fix wording in manual
Date: Fri, 16 Apr 2021 15:54:13 +0000
Message-ID: <119638.patch.7856e40da626@nixpkgs.nixlore.dev>
In-Reply-To: <119638@nixpkgs.nixlore.dev>
References: <119638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119638/commits/7856e40da626766c67f631dcc434814e22d93c78
X-GitHub-Login: beardhatcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/nextcloud.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/nextcloud.xml b/nixos/modules/services/web-apps/nextcloud.xml
index f51d1304c1b6..9d9cb8dfb3f2 100644
--- a/nixos/modules/services/web-apps/nextcloud.xml
+++ b/nixos/modules/services/web-apps/nextcloud.xml
@@ -239,7 +239,7 @@
   </para>
 
   <para>
-   Alternatively, extra apps can also be declared in with the <xref linkend="opt-services.nextcloud.extraApps" /> setting.
+   Alternatively, extra apps can also be declared with the <xref linkend="opt-services.nextcloud.extraApps" /> setting.
    When using this setting, apps can no longer be managed statefully because this can lead to Nextcloud updating apps
    that are managed by Nix. If you want automatic updates it is recommended that you use web interface to install apps.
   </para>
