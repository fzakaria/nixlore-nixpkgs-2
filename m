From: "Pablo Ovelleiro Corral" <github@pablo.tools>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update nixos/modules/services/security/vaultwarden/default.nix
Date: Mon, 14 Feb 2022 10:44:01 +0000
Message-ID: <159973.patch.b82509901ae5@nixpkgs.nixlore.dev>
In-Reply-To: <159973@nixpkgs.nixlore.dev>
References: <159973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159973/commits/b82509901ae5dbceaf7ad72c6582a0d301fee656
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Aaron Andersen <aaron@fosslib.net>
---
 nixos/modules/services/security/vaultwarden/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/vaultwarden/default.nix b/nixos/modules/services/security/vaultwarden/default.nix
index 92cf38ec91e3..793ed86cd689 100644
--- a/nixos/modules/services/security/vaultwarden/default.nix
+++ b/nixos/modules/services/security/vaultwarden/default.nix
@@ -90,7 +90,13 @@ in {
       type = str;
       default = "/var/lib/bitwarden_rs";
       description = ''
-        The directory under which vaultwarden save it's data.
+        The directory under which vaultwarden save its data.
+
+        <note><para>
+          If left as the default value this directory will automatically be created before
+          the vaultwarden server starts, otherwise the sysadmin is responsible
+          for ensuring the directory exists with appropriate ownership and permissions.
+        </para></note>
       '';
     };
 
