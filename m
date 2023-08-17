From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] aws-sam-cli: add meta.mainProgram
Date: Thu, 17 Aug 2023 17:00:37 +0000
Message-ID: <249774.patch.565ebb629fa7@nixpkgs.nixlore.dev>
In-Reply-To: <249774@nixpkgs.nixlore.dev>
References: <249774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249774/commits/565ebb629fa79075b214e941d2139aaa5d156272
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/aws-sam-cli/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/aws-sam-cli/default.nix b/pkgs/development/tools/aws-sam-cli/default.nix
index e8368a3ca76a..7ddeaee8d726 100644
--- a/pkgs/development/tools/aws-sam-cli/default.nix
+++ b/pkgs/development/tools/aws-sam-cli/default.nix
@@ -62,6 +62,7 @@ python3.pkgs.buildPythonApplication rec {
     homepage = "https://github.com/awslabs/aws-sam-cli";
     changelog = "https://github.com/aws/aws-sam-cli/releases/tag/v${version}";
     license = licenses.asl20;
+    mainProgram = "sam";
     maintainers = with maintainers; [ lo1tuma anthonyroussel ];
   };
 }
