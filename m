From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <vladimir.cunat@nic.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/40] python3Packages.pyhanko-certvalidator: drop an expired test
Date: Fri, 23 Sep 2022 05:46:10 +0000
Message-ID: <192564.patch.496dfb82bf12@nixpkgs.nixlore.dev>
In-Reply-To: <192564@nixpkgs.nixlore.dev>
References: <192564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192564/commits/496dfb82bf126f571deac693077962d575a98f7e
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b81cbeceef3b17fb4e8cad8fb2fb0bbee8718f70)
---
 .../python-modules/pyhanko-certvalidator/default.nix            | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pyhanko-certvalidator/default.nix b/pkgs/development/python-modules/pyhanko-certvalidator/default.nix
index 4675e48a5646..5763a4c4bed6 100644
--- a/pkgs/development/python-modules/pyhanko-certvalidator/default.nix
+++ b/pkgs/development/python-modules/pyhanko-certvalidator/default.nix
@@ -58,6 +58,8 @@ buildPythonPackage rec {
     "test_revocation_mode_hard_aiohttp_autofetch"
     # The path could not be validated because no revocation information could be found for intermediate certificate 1
     "test_revocation_mode_hard"
+    # certificate expired 2022-09-17
+    "test_revocation_mode_soft"
   ];
 
   pythonImportsCheck = [
