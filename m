From: "Phillip Cloud" <cloud@standard.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] google-compute-engine: remove namePrefix setting
Date: Mon, 05 Apr 2021 10:59:08 +0000
Message-ID: <118585.patch.a9d8afeba97a@nixpkgs.nixlore.dev>
In-Reply-To: <118585@nixpkgs.nixlore.dev>
References: <118585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118585/commits/a9d8afeba97a3c472916bb79fcd304339e648e48
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/virtualization/google-compute-engine/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/virtualization/google-compute-engine/default.nix b/pkgs/tools/virtualization/google-compute-engine/default.nix
index 0606bef08d1c..1aa5674a0e8a 100644
--- a/pkgs/tools/virtualization/google-compute-engine/default.nix
+++ b/pkgs/tools/virtualization/google-compute-engine/default.nix
@@ -13,7 +13,6 @@
 buildPythonPackage rec {
   pname = "google-compute-engine";
   version = "20190124";
-  namePrefix = "";
 
   src = fetchFromGitHub {
     owner = "GoogleCloudPlatform";
