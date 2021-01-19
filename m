From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aioh2: mark as broken
Date: Tue, 19 Jan 2021 11:26:33 +0000
Message-ID: <109944.patch.07721be03c80@nixpkgs.nixlore.dev>
In-Reply-To: <109944@nixpkgs.nixlore.dev>
References: <109944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109944/commits/07721be03c803b3784a5d0d8d27318e672721440
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is unmaintained and requires an old version of h2.
---
 pkgs/development/python-modules/aioh2/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/aioh2/default.nix b/pkgs/development/python-modules/aioh2/default.nix
index 6af4c4230b0e..8a6496a49277 100644
--- a/pkgs/development/python-modules/aioh2/default.nix
+++ b/pkgs/development/python-modules/aioh2/default.nix
@@ -19,5 +19,6 @@ buildPythonPackage rec {
     description = "HTTP/2 implementation with hyper-h2 on Python 3 asyncio";
     license = licenses.bsd3;
     maintainers = [ maintainers.qyliss ];
+    broken = true; # 2021-01-19, requires old version of h2
   };
 }
