From: "Sebastiaan-Alvarez-Rodriguez" <sebastiaanalva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Added trailing newline
Date: Sun, 15 Jan 2023 00:17:12 +0000
Message-ID: <210794.patch.ca729ade63a1@nixpkgs.nixlore.dev>
In-Reply-To: <210794@nixpkgs.nixlore.dev>
References: <210794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210794/commits/ca729ade63a162cf48060dc4e5f74b7bd9bbfc07
X-GitHub-Login: Sebastiaan-Alvarez-Rodriguez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-nine/default.nix      | 2 +-
 pkgs/development/python-modules/django-nonefield/default.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-nine/default.nix b/pkgs/development/python-modules/django-nine/default.nix
index 50e29795c733..613fae20b5d4 100644
--- a/pkgs/development/python-modules/django-nine/default.nix
+++ b/pkgs/development/python-modules/django-nine/default.nix
@@ -27,4 +27,4 @@ buildPythonPackage rec {
     license = licenses.lgpl21Plus;
     maintainers = with maintainers; [ sebastiaan ];
   };
-}
\ No newline at end of file
+}
diff --git a/pkgs/development/python-modules/django-nonefield/default.nix b/pkgs/development/python-modules/django-nonefield/default.nix
index 5944ae9f5c75..fb80ff484ab0 100644
--- a/pkgs/development/python-modules/django-nonefield/default.nix
+++ b/pkgs/development/python-modules/django-nonefield/default.nix
@@ -32,4 +32,4 @@ buildPythonPackage rec {
     license = licenses.lgpl21Plus;
     maintainers = with maintainers; [ sebastiaan ];
   };
-}
\ No newline at end of file
+}
