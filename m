From: "Brecht Savelkoul" <brecht.savelkoul@alumni.lse.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/lighttpd: add new mod_authn_* modules
Date: Tue, 10 Aug 2021 20:51:43 +0000
Message-ID: <133427.patch.bc0d17599d62@nixpkgs.nixlore.dev>
In-Reply-To: <133427@nixpkgs.nixlore.dev>
References: <133427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133427/commits/bc0d17599d626681f8871bf102f2d4dc96578d2a
X-GitHub-Login: brechtcs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These three new authentication modules have been
added since this list was last updated
---
 nixos/modules/services/web-servers/lighttpd/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/web-servers/lighttpd/default.nix b/nixos/modules/services/web-servers/lighttpd/default.nix
index 7a691aa78915..34702fd05595 100644
--- a/nixos/modules/services/web-servers/lighttpd/default.nix
+++ b/nixos/modules/services/web-servers/lighttpd/default.nix
@@ -38,10 +38,13 @@ let
     "mod_rrdtool"
     "mod_accesslog"
     # Remaining list of modules, order assumed to be unimportant.
+    "mod_authn_dbi"
     "mod_authn_file"
     "mod_authn_gssapi"
     "mod_authn_ldap"
     "mod_authn_mysql"
+    "mod_authn_pam"
+    "mod_authn_sasl"
     "mod_cml"
     "mod_deflate"
     "mod_evasive"
