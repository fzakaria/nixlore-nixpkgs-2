From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python37Packages.loguru: 0.4.1 -> 0.5.0
Date: Sat, 23 May 2020 12:39:56 +0000
Message-ID: <88684.patch.9c9781863cec@nixpkgs.nixlore.dev>
In-Reply-To: <88684@nixpkgs.nixlore.dev>
References: <88684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88684/commits/9c9781863cec5bb97f7a3375e2f73ce1d2796bb7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/loguru/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/loguru/default.nix b/pkgs/development/python-modules/loguru/default.nix
index 410ca27c8aa0..a85f8801a1d0 100644
--- a/pkgs/development/python-modules/loguru/default.nix
+++ b/pkgs/development/python-modules/loguru/default.nix
@@ -2,12 +2,12 @@
 
 buildPythonPackage rec {
   pname = "loguru";
-  version = "0.4.1";
+  version = "0.5.0";
   
   disabled = isPy27;
   src = fetchPypi {
     inherit pname version;
-    sha256 = "a6101fd435ac89ba5205a105a26a6ede9e4ddbb4408a6e167852efca47806d11";
+    sha256 = "15mv7l03sq0y512szxklnchlrcabwf4sk74h7n32zqp5kgsny3hy";
   };
 
   checkInputs = [ pytestCheckHook colorama ];
