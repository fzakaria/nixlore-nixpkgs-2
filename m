From: "Scriptkiddi" <fritz@otlinghaus.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gogoclient: add types
Date: Fri, 29 Jan 2021 07:40:33 +0000
Message-ID: <111126.patch.f2764e1f71cf@nixpkgs.nixlore.dev>
In-Reply-To: <111126@nixpkgs.nixlore.dev>
References: <111126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111126/commits/f2764e1f71cfb6f3c09a4430e0e596dc6d6da479
X-GitHub-Login: Scriptkiddi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/gogoclient.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/networking/gogoclient.nix b/nixos/modules/services/networking/gogoclient.nix
index 99455b183144..1205321818b9 100644
--- a/nixos/modules/services/networking/gogoclient.nix
+++ b/nixos/modules/services/networking/gogoclient.nix
@@ -28,6 +28,7 @@ in
 
       username = mkOption {
         default = "";
+        type = types.str;
         description = ''
           Your Gateway6 login name, if any.
         '';
@@ -42,6 +43,7 @@ in
       };
 
       server = mkOption {
+        type = types.str;
         default = "anonymous.freenet6.net";
         example = "broker.freenet6.net";
         description = "The Gateway6 server to be used.";
