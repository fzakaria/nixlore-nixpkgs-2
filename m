From: "Vince van Oosten" <techhazard@codeforyouand.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] remove legacy markdown spec for description
Date: Fri, 23 Jun 2023 00:16:26 +0000
Message-ID: <239268.patch.856bee3caaed@nixpkgs.nixlore.dev>
In-Reply-To: <239268@nixpkgs.nixlore.dev>
References: <239268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239268/commits/856bee3caaedda4c848f0613637c9f1103e9ba60
X-GitHub-Login: techhazard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/openvpn.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/openvpn.nix b/nixos/modules/services/networking/openvpn.nix
index c72095283ca2..f7a05b7a15f1 100644
--- a/nixos/modules/services/networking/openvpn.nix
+++ b/nixos/modules/services/networking/openvpn.nix
@@ -194,7 +194,7 @@ in
 
           authUserPassFile = mkOption {
             default = null;
-            description = lib.mdDoc ''Specify a file path to use as `auth-user-pass ''${authUserPass}`. File will not be included in the nix store unless you specify it as a path `authUserFile = ./myauthfile`'';
+            description = ''Specify a file path to use as `auth-user-pass ''${authUserPass}`. File will not be included in the nix store unless you specify it as a path `authUserFile = ./myauthfile`'';
             type = types.nullOr types.str;
           };
 
