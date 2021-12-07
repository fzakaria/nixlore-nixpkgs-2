From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/displayManagers: type the last option
Date: Tue, 07 Dec 2021 17:28:28 +0000
Message-ID: <149413.patch.1f43f12013d7@nixpkgs.nixlore.dev>
In-Reply-To: <149413@nixpkgs.nixlore.dev>
References: <149413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149413/commits/1f43f12013d7eae07a3d139e4a4ba37ff08570ed
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/display-managers/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/x11/display-managers/default.nix b/nixos/modules/services/x11/display-managers/default.nix
index bdc46faa7fd0..8231e4303bfb 100644
--- a/nixos/modules/services/x11/display-managers/default.nix
+++ b/nixos/modules/services/x11/display-managers/default.nix
@@ -217,6 +217,7 @@ in
 
       session = mkOption {
         default = [];
+        type = with types; listOf attrs;
         example = literalExpression
           ''
             [ { manage = "desktop";
