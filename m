From: "Maksym Balatsko" <maksym.balatsko-ext@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.mypy-boto3-*: add myself (mbalatsko) as maintainer
Date: Sat, 30 Sep 2023 15:31:49 +0000
Message-ID: <258216.patch.a097cfe10a5e@nixpkgs.nixlore.dev>
In-Reply-To: <258216@nixpkgs.nixlore.dev>
References: <258216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258216/commits/a097cfe10a5e074218e00de705a18e32ab1c4c28
X-GitHub-Login: mbalatsko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index c6d5027ef377..9beda6e1aab5 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -37,7 +37,7 @@ let
         description = "Type annotations for boto3 ${serviceName}";
         homepage = "https://github.com/youtype/mypy_boto3_builder";
         license = with licenses; [ mit ];
-        maintainers = with maintainers; [ fab ];
+        maintainers = with maintainers; [ fab mbalatsko ];
       };
     };
 in
