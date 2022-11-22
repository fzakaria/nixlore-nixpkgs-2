From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python310Packages.django-maintenance-mode: fix lint issue
Date: Tue, 22 Nov 2022 14:52:15 +0000
Message-ID: <202358.patch.0ea13cc6ca43@nixpkgs.nixlore.dev>
In-Reply-To: <202358@nixpkgs.nixlore.dev>
References: <202358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202358/commits/0ea13cc6ca439da8c18d4e09abcc3694a781ecb8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-maintenance-mode/default.nix           | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/django-maintenance-mode/default.nix b/pkgs/development/python-modules/django-maintenance-mode/default.nix
index 9c59db00a7f2..d22ae9025f8b 100644
--- a/pkgs/development/python-modules/django-maintenance-mode/default.nix
+++ b/pkgs/development/python-modules/django-maintenance-mode/default.nix
@@ -4,6 +4,7 @@
 , pytest
 , django
 , python-fsutil
+, pythonOlder
 }:
 
 buildPythonPackage rec {
