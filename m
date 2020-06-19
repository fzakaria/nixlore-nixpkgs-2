From: "Konrad Borowski" <konrad@borowski.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.zconfig: unmark as broken
Date: Fri, 19 Jun 2020 12:30:23 +0000
Message-ID: <91099.patch.e5959057b11c@nixpkgs.nixlore.dev>
In-Reply-To: <91099@nixpkgs.nixlore.dev>
References: <91099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91099/commits/e5959057b11cb392784908faf8a31b85f2c63b08
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/zconfig/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/zconfig/default.nix b/pkgs/development/python-modules/zconfig/default.nix
index abd5e060c217..f68164284dad 100644
--- a/pkgs/development/python-modules/zconfig/default.nix
+++ b/pkgs/development/python-modules/zconfig/default.nix
@@ -25,6 +25,5 @@ buildPythonPackage rec {
     homepage = https://pypi.python.org/pypi/ZConfig;
     license = licenses.zpl20;
     maintainers = [ maintainers.goibhniu ];
-    broken = true;
   };
 }
