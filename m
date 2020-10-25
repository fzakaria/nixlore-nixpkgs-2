From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] django_lts: fix evaluation
Date: Sun, 25 Oct 2020 12:09:53 +0000
Message-ID: <101643.patch.166d67c29c69@nixpkgs.nixlore.dev>
In-Reply-To: <101643@nixpkgs.nixlore.dev>
References: <101643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101643/commits/166d67c29c69c0198937e8a632109ae996276b9a
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5aca07da615d..e81424375789 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1662,7 +1662,7 @@ in {
 
   django-logentry-admin = callPackage ../development/python-modules/django-logentry-admin { };
 
-  django_lts = self.django_2_2;
+  django_lts = self.django_2;
 
   django-mailman3 = callPackage ../development/python-modules/django-mailman3 { };
 
