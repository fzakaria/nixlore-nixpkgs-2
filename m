From: "AxelTLarsson" <axel@arthro.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodePackages.aws-cdk: 2.92.0 -> 2.95.1
Date: Tue, 12 Sep 2023 10:34:36 +0000
Message-ID: <254720.patch.c6d66e3463f1@nixpkgs.nixlore.dev>
In-Reply-To: <254720@nixpkgs.nixlore.dev>
References: <254720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254720/commits/c6d66e3463f1412fe81da7177b924088ea4c9f59
X-GitHub-Login: axeltlarsson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/node-packages/node-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
index 834b3ba86a96..07dff1d557be 100644
--- a/pkgs/development/node-packages/node-packages.nix
+++ b/pkgs/development/node-packages/node-packages.nix
@@ -75746,10 +75746,10 @@ in
   aws-cdk = nodeEnv.buildNodePackage {
     name = "aws-cdk";
     packageName = "aws-cdk";
-    version = "2.92.0";
+    version = "2.95.1";
     src = fetchurl {
-      url = "https://registry.npmjs.org/aws-cdk/-/aws-cdk-2.92.0.tgz";
-      sha512 = "9aAWJvZWSBJQxcsDopXYUAm6/pGz6vOQy2zfkn+YBuBkNelvW+ok15KPY4xn5m76tYnN79W03Gnfp/nxZUlcww==";
+      url = "https://registry.npmjs.org/aws-cdk/-/aws-cdk-2.95.1.tgz";
+      sha512 = "KUJ63n2cB6qxpsHARmMWDhu8VITA7rKvYybbfS7BaBpXl4Tb9Bt/mEAY1EeVeyO/mpInvSRpMpdjyqE0kNAKtA==";
     };
     dependencies = [
       sources."fsevents-2.3.2"
