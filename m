From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mwparserfromhell: 0.7.2 -> 0.7.3
Date: Sun, 13 Dec 2026 02:56:47 +0000
Message-ID: <601648.patch.7c6614612e99@nixpkgs.nixlore.dev>
In-Reply-To: <601648@nixpkgs.nixlore.dev>
References: <601648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601648/commits/7c6614612e99568a2db5e0d733ed40aea740ac33
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mwparserfromhell/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mwparserfromhell/default.nix b/pkgs/development/python-modules/mwparserfromhell/default.nix
index 79b5fe13dcf3..513d243957b6 100644
--- a/pkgs/development/python-modules/mwparserfromhell/default.nix
+++ b/pkgs/development/python-modules/mwparserfromhell/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mwparserfromhell";
-  version = "0.7.2";
+  version = "0.7.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "earwig";
     repo = "mwparserfromhell";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yPj272bMh/pLapc7lDgP4+AnDBpE2FrDICRUxizIcSA=";
+    hash = "sha256-xKT7b9gXesNw/5neDT7G3rcryCaF7B9hBdV+ENC3pHY=";
   };
 
   postPatch = ''
