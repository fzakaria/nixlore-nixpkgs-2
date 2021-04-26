From: "moritz bust" <mbust+github@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] octoprint.python.pkgs.octoprint-ldap: refactor license
Date: Mon, 26 Apr 2021 02:23:11 +0000
Message-ID: <120689.patch.f49d32b21887@nixpkgs.nixlore.dev>
In-Reply-To: <120689@nixpkgs.nixlore.dev>
References: <120689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120689/commits/f49d32b218870f1c12f70960bfa779cae09a946d
X-GitHub-Login: busti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Fabian Affolter <mail@fabian-affolter.ch>
---
 pkgs/applications/misc/octoprint/plugins.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/octoprint/plugins.nix b/pkgs/applications/misc/octoprint/plugins.nix
index b5aeadffd425..b3b521a2b6b6 100644
--- a/pkgs/applications/misc/octoprint/plugins.nix
+++ b/pkgs/applications/misc/octoprint/plugins.nix
@@ -222,7 +222,7 @@ in {
     meta = with lib; {
       description = "Octoprint LDAP auth plugin";
       homepage = "https://github.com/gillg/OctoPrint-LDAP";
-      license = licenses.agpl3;
+      license = licenses.agpl3Only;
       maintainers = with maintainers; [ busti ];
     };
   };
