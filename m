From: "Ivan Tham" <pickfire@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ibus: fix typo in example
Date: Thu, 22 Oct 2020 17:48:24 +0000
Message-ID: <101404.patch.49a232f4774c@nixpkgs.nixlore.dev>
In-Reply-To: <101404@nixpkgs.nixlore.dev>
References: <101404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101404/commits/49a232f4774c3164f973c549ff4be205f41c2513
X-GitHub-Login: pickfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/i18n/input-method/ibus.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/i18n/input-method/ibus.nix b/nixos/modules/i18n/input-method/ibus.nix
index cf24ecf58631..85836f078281 100644
--- a/nixos/modules/i18n/input-method/ibus.nix
+++ b/nixos/modules/i18n/input-method/ibus.nix
@@ -48,7 +48,7 @@ in
       panel = mkOption {
         type = with types; nullOr path;
         default = null;
-        example = literalExample "''${pkgs.plasma5.plasma-desktop}/lib/libexec/kimpanel-ibus-panel";
+        example = literalExample "'${pkgs.plasma5.plasma-desktop}/lib/libexec/kimpanel-ibus-panel'";
         description = "Replace the IBus panel with another panel.";
       };
     };
