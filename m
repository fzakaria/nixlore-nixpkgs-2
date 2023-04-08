From: "Bheesham Persaud" <me@bheesham.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ec2instanceconnectcli: 1.0.2 -> 1.0.3
Date: Sat, 08 Apr 2023 03:49:27 +0000
Message-ID: <225255.patch.2cd14d77467a@nixpkgs.nixlore.dev>
In-Reply-To: <225255@nixpkgs.nixlore.dev>
References: <225255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225255/commits/2cd14d77467a64cd0985e4d2a74df0c9a0eeccd8
X-GitHub-Login: bheesham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/virtualization/ec2instanceconnectcli/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/virtualization/ec2instanceconnectcli/default.nix b/pkgs/tools/virtualization/ec2instanceconnectcli/default.nix
index 1ce3c5d2f1b4..27830f9645ca 100644
--- a/pkgs/tools/virtualization/ec2instanceconnectcli/default.nix
+++ b/pkgs/tools/virtualization/ec2instanceconnectcli/default.nix
@@ -2,11 +2,11 @@
 
 buildPythonPackage rec {
   pname = "ec2instanceconnectcli";
-  version = "1.0.2";
+  version = "1.0.3";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-VaCyCnEhSx1I3bNo57p0IXf92+tO1tT7KSUXzO1IyIU=";
+    sha256 = "sha256-/U59a6od0JI27VHX+Bvue/7tQy+iwU+g8yt9/GgdoH4=";
   };
 
   propagatedBuildInputs = [ boto3 cryptography ];
