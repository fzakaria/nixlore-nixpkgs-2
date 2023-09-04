From: "Maksym Balatsko" <maksym.balatsko-ext@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.mypy-boto3-*: add myself (mbalatsko) as maintainer
Date: Mon, 04 Sep 2023 20:54:38 +0000
Message-ID: <253315.patch.bec2e724cd2d@nixpkgs.nixlore.dev>
In-Reply-To: <253315@nixpkgs.nixlore.dev>
References: <253315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253315/commits/bec2e724cd2d88992085aab1d3a41f9b796cb838
X-GitHub-Login: mbalatsko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 9713c036de057..19fb33b2f1abf 100644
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
