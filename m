From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django: 2 -> 3
Date: Tue, 08 Feb 2022 21:15:07 +0000
Message-ID: <158714.patch.bda98a217755@nixpkgs.nixlore.dev>
In-Reply-To: <158714@nixpkgs.nixlore.dev>
References: <158714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158714/commits/bda98a21775577be870ee3e897cefde1f235c34b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Django 3.2 is the current LTS version, supported until April 2024.
---
 pkgs/top-level/python-packages.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b2d29109bfd7..680582388af7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2190,12 +2190,11 @@ in {
 
   distutils_extra = callPackage ../development/python-modules/distutils_extra { };
 
-  django = self.django_2;
+  django = self.django_3;
 
-  # Current LTS
   django_2 = callPackage ../development/python-modules/django/2.nix { };
 
-  # Current latest
+  # Current LTS
   django_3 = callPackage ../development/python-modules/django/3.nix { };
 
   django-allauth = callPackage ../development/python-modules/django-allauth { };
