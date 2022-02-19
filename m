From: =?utf-8?q?Jakub_Koz=C5=82owski?= <kubukoz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] Add missing meta
Date: Sat, 19 Feb 2022 23:47:00 +0000
Message-ID: <160978.patch.adf075290487@nixpkgs.nixlore.dev>
In-Reply-To: <160978@nixpkgs.nixlore.dev>
References: <160978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160978/commits/adf0752904879b91808dd2a76413cdcec1715565
X-GitHub-Login: kubukoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/overrides.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/extensions/overrides.nix b/pkgs/applications/editors/vscode/extensions/overrides.nix
index 05f7c6182096..cd56d2111df3 100644
--- a/pkgs/applications/editors/vscode/extensions/overrides.nix
+++ b/pkgs/applications/editors/vscode/extensions/overrides.nix
@@ -82,7 +82,7 @@ self: super: {
       license = licenses.mit;
     };
   };
-  bodil.file-browser.license = licenses.lgpl3Plus;
+  bodil.file-browser.meta.license = licenses.lgpl3Plus;
   chenglou92.rescript-vscode = callPackage ./rescript { };
   christian-kohler.path-intellisense.meta.license = licenses.mit;
   cmschuetz12.wal.meta.license = licenses.mit;
