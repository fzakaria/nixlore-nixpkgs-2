From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.dm-sonnet: mark broken
Date: Fri, 23 Sep 2022 18:06:53 +0000
Message-ID: <192655.patch.87e92f312182@nixpkgs.nixlore.dev>
In-Reply-To: <192655@nixpkgs.nixlore.dev>
References: <192655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192655/commits/87e92f3121826a3757f3daef5cde14030a3f6e4c
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dm-sonnet/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/dm-sonnet/default.nix b/pkgs/development/python-modules/dm-sonnet/default.nix
index f857eac8503b..7df3e767c63b 100644
--- a/pkgs/development/python-modules/dm-sonnet/default.nix
+++ b/pkgs/development/python-modules/dm-sonnet/default.nix
@@ -50,5 +50,7 @@ buildPythonPackage rec {
     homepage = "https://github.com/deepmind/sonnet";
     license = licenses.asl20;
     maintainers = with maintainers; [ onny ];
+    # ERROR: No matching distribution found for etils[epath]
+    broken = true; # at 2022-10-04
   };
 }
