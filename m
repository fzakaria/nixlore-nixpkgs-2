From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312: 3.12.0a2 -> 3.12.0a3
Date: Wed, 07 Dec 2022 01:38:29 +0000
Message-ID: <204900.patch.1328f79d819c@nixpkgs.nixlore.dev>
In-Reply-To: <204900@nixpkgs.nixlore.dev>
References: <204900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204900/commits/1328f79d819c57eae0b392b6c1860e70cebf28f7
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://docs.python.org/3.12/whatsnew/changelog.html#python-3-12-0-alpha3
https://pythoninsider.blogspot.com/2022/12/python-3111-3109-3916-3816-3716-and.html

Fixes: CVE-2022-45061
---
 pkgs/development/interpreters/python/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
index 92a3f248dcd9..d63eb31e8351 100644
--- a/pkgs/development/interpreters/python/default.nix
+++ b/pkgs/development/interpreters/python/default.nix
@@ -208,9 +208,9 @@ in {
       major = "3";
       minor = "12";
       patch = "0";
-      suffix = "a2";
+      suffix = "a3";
     };
-    sha256 = "sha256-Hq/BOE5TLKxkMmMqdzUO9QShFMQjXB9vKoX4F/Wxkmo=";
+    sha256 = "sha256-G2SzB14KkkGXTlgOCbCckRehxOK+aYA5IB7x2Kc0U9E=";
     inherit (darwin) configd;
     inherit passthruFun;
   };
