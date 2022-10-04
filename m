From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.tensorflow-datasets: mark broken
Date: Tue, 04 Oct 2022 15:58:26 +0000
Message-ID: <194438.patch.6ba0d0867fab@nixpkgs.nixlore.dev>
In-Reply-To: <194438@nixpkgs.nixlore.dev>
References: <194438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194438/commits/6ba0d0867fabda197cc582f982b7a5fa5ad6877a
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tensorflow-datasets/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/tensorflow-datasets/default.nix b/pkgs/development/python-modules/tensorflow-datasets/default.nix
index 1afd6c55a3fb..cf06d2851d25 100644
--- a/pkgs/development/python-modules/tensorflow-datasets/default.nix
+++ b/pkgs/development/python-modules/tensorflow-datasets/default.nix
@@ -149,5 +149,7 @@ buildPythonPackage rec {
     homepage = "https://www.tensorflow.org/datasets/overview";
     license = licenses.asl20;
     maintainers = with maintainers; [ ndl ];
+    # ERROR: No matching distribution found for protobuf<4,>=3.12.2
+    broken = true; # at 2022-10-04
   };
 }
