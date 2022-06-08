From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python310Packages.dash: add input
Date: Wed, 08 Jun 2022 07:41:54 +0000
Message-ID: <176856.patch.e0d8c56200fd@nixpkgs.nixlore.dev>
In-Reply-To: <176856@nixpkgs.nixlore.dev>
References: <176856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176856/commits/e0d8c56200fd7ec9a325dd80a8f4ef5a8de9209b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dash/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/dash/default.nix b/pkgs/development/python-modules/dash/default.nix
index d29a6321623b..eb2e64191091 100644
--- a/pkgs/development/python-modules/dash/default.nix
+++ b/pkgs/development/python-modules/dash/default.nix
@@ -1,4 +1,5 @@
 { lib
+, buildPythonPackage
 , celery
 , dash-core-components
 , dash-html-components
