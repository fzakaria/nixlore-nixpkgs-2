From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] infoqscraper: mark broken
Date: Fri, 09 Apr 2021 21:06:01 +0000
Message-ID: <118934.patch.a38f4344fa2f@nixpkgs.nixlore.dev>
In-Reply-To: <118934@nixpkgs.nixlore.dev>
References: <118934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118934/commits/a38f4344fa2f3e5bce40366a36083e16bf07aa6f
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/infoqscraper/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/infoqscraper/default.nix b/pkgs/development/python-modules/infoqscraper/default.nix
index b250dfc6c7f6..629f343a7cb9 100644
--- a/pkgs/development/python-modules/infoqscraper/default.nix
+++ b/pkgs/development/python-modules/infoqscraper/default.nix
@@ -28,6 +28,9 @@ buildPythonPackage rec {
     homepage = "https://github.com/cykl/infoqscraper/wiki";
     license = licenses.mit;
     maintainers = with maintainers; [ edwtjo ];
+    # infoq HTML has changed:
+    # https://github.com/cykl/infoqscraper/issues/29
+    broken = true;
   };
 
 }
