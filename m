From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.airthings-ble: 1.3.1 -> 1.4.1
Date: Sun, 13 Dec 2026 20:07:27 +0000
Message-ID: <601989.patch.999545767bd4@nixpkgs.nixlore.dev>
In-Reply-To: <601989@nixpkgs.nixlore.dev>
References: <601989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601989/commits/999545767bd40c51cdab3f43d085279673ba875f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/airthings-ble/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/airthings-ble/default.nix b/pkgs/development/python-modules/airthings-ble/default.nix
index 04773f16c460..fac5251e809c 100644
--- a/pkgs/development/python-modules/airthings-ble/default.nix
+++ b/pkgs/development/python-modules/airthings-ble/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "airthings-ble";
-  version = "1.3.1";
+  version = "1.4.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Airthings";
     repo = "airthings-ble";
     tag = version;
-    hash = "sha256-W9Cy5iOwQKDeyr40w/U4V61YyW7LprS24rxkHZL0OCY=";
+    hash = "sha256-A8naSZSyvTYWwyzJMQM5aRdQECCeHYwfpkzpn7USQvw=";
   };
 
   build-system = [ poetry-core ];
