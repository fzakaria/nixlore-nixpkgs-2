From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] 7-bytes shorter sha256
Date: Thu, 10 Mar 2022 17:37:51 +0000
Message-ID: <163584.patch.e3920be8c21d@nixpkgs.nixlore.dev>
In-Reply-To: <163584@nixpkgs.nixlore.dev>
References: <163584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163584/commits/e3920be8c21d01143a8a6e72a84f2fd919034fd3
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/opensfm/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/opensfm/default.nix b/pkgs/development/python-modules/opensfm/default.nix
index 6c9b954952f5..a2bfa2381f17 100644
--- a/pkgs/development/python-modules/opensfm/default.nix
+++ b/pkgs/development/python-modules/opensfm/default.nix
@@ -50,7 +50,7 @@ buildPythonPackage rec {
     owner = "mapillary";
     repo = pname;
     rev = "536b6e1414c8a93f0815dbae85d03749daaa5432";
-    sha256 = "sha256-Nfl20dFF2PKOkIvHbRxu1naU+qhz4whLXJvX5c5Wnwo=";
+    sha256 = "Nfl20dFF2PKOkIvHbRxu1naU+qhz4whLXJvX5c5Wnwo=";
   };
   patches = [
     ./0002-cmake-find-system-distributed-gtest.patch
