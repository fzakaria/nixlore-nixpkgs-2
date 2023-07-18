From: "Jack Connors" <jack.connors@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/boinc: add boinc-headless example to package option
Date: Tue, 18 Jul 2023 10:55:37 +0000
Message-ID: <244146.patch.9bc84eba6f1e@nixpkgs.nixlore.dev>
In-Reply-To: <244146@nixpkgs.nixlore.dev>
References: <244146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244146/commits/9bc84eba6f1eb30dbc526895b8e934f4be7470ab
X-GitHub-Login: GiggleSquid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/computing/boinc/client.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/computing/boinc/client.nix b/nixos/modules/services/computing/boinc/client.nix
index 1879fef9666f..51475171bf3f 100644
--- a/nixos/modules/services/computing/boinc/client.nix
+++ b/nixos/modules/services/computing/boinc/client.nix
@@ -31,6 +31,7 @@ in
         type = types.package;
         default = pkgs.boinc;
         defaultText = literalExpression "pkgs.boinc";
+        example = literalExpression "pkgs.boinc-headless";
         description = lib.mdDoc ''
           Which BOINC package to use.
         '';
