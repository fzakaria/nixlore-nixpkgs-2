From: "Arjan Schrijver" <github@anymore.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Add upstream issue link and remove platforms
Date: Mon, 28 Mar 2022 13:21:38 +0000
Message-ID: <166075.patch.962bdf1a0f05@nixpkgs.nixlore.dev>
In-Reply-To: <166075@nixpkgs.nixlore.dev>
References: <166075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166075/commits/962bdf1a0f0571d6d06323c6846e3f1f3324fd9d
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/notifymuch/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/notifymuch/default.nix b/pkgs/development/python-modules/notifymuch/default.nix
index 96f060c1db5b..bc1610e2ca94 100644
--- a/pkgs/development/python-modules/notifymuch/default.nix
+++ b/pkgs/development/python-modules/notifymuch/default.nix
@@ -18,6 +18,7 @@ buildPythonApplication rec {
   src = fetchFromGitHub {
     owner = "kspi";
     repo = "notifymuch";
+    # https://github.com/kspi/notifymuch/issues/11
     rev = "9d4aaf54599282ce80643b38195ff501120807f0";
     sha256 = "1lssr7iv43mp5v6nzrfbqlfzx8jcc7m636wlfyhhnd8ydd39n6k4";
   };
@@ -47,6 +48,5 @@ buildPythonApplication rec {
     homepage = "https://github.com/kspi/notifymuch";
     maintainers = with maintainers; [ arjan-s ];
     license = licenses.gpl3;
-    platforms = with platforms; [ linux ];
   };
 }
