From: =?utf-8?q?Jakub_K=C4=85dzio=C5=82ka?= <kuba@kadziolka.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] volatility: Make the screenshot tool work
Date: Fri, 09 Jul 2021 16:59:28 +0000
Message-ID: <129772.patch.d5dc6f0b2504@nixpkgs.nixlore.dev>
In-Reply-To: <129772@nixpkgs.nixlore.dev>
References: <129772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129772/commits/d5dc6f0b2504c87c4eb773994f6c3c82ce803674
X-GitHub-Login: meithecatte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/volatility/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/volatility/default.nix b/pkgs/tools/security/volatility/default.nix
index 6cc5ddbfb4cf..5bb06cb34bc3 100644
--- a/pkgs/tools/security/volatility/default.nix
+++ b/pkgs/tools/security/volatility/default.nix
@@ -13,7 +13,7 @@ pythonPackages.buildPythonApplication rec {
 
   doCheck = false;
 
-  propagatedBuildInputs = [ pythonPackages.pycrypto pythonPackages.distorm3 ];
+  propagatedBuildInputs = [ pythonPackages.pycrypto pythonPackages.distorm3 pythonPackages.pillow ];
 
   meta = with lib; {
     homepage = "https://www.volatilityfoundation.org/";
