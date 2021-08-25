From: "Silvan Mosberger" <contact@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] formats: Fix yaml test
Date: Wed, 25 Aug 2021 23:58:48 +0000
Message-ID: <135719.patch.c511b4e1f961@nixpkgs.nixlore.dev>
In-Reply-To: <135719@nixpkgs.nixlore.dev>
References: <135719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135719/commits/c511b4e1f9611b7716d66260554489e717722f13
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Faulty test result was introduced in https://github.com/NixOS/nixpkgs/pull/133807
---
 pkgs/pkgs-lib/tests/formats.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/pkgs-lib/tests/formats.nix b/pkgs/pkgs-lib/tests/formats.nix
index 14cc85eff31d..2bc4e407fe75 100644
--- a/pkgs/pkgs-lib/tests/formats.nix
+++ b/pkgs/pkgs-lib/tests/formats.nix
@@ -77,8 +77,8 @@ in runBuildTests {
       'false': false
       float: 3.141
       list:
-        - null
-        - null
+      - null
+      - null
       'null': null
       path: ${./formats.nix}
       str: foo
