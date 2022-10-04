From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.apache-beam: mark broken
Date: Tue, 04 Oct 2022 15:34:09 +0000
Message-ID: <194436.patch.9ee502b4e609@nixpkgs.nixlore.dev>
In-Reply-To: <194436@nixpkgs.nixlore.dev>
References: <194436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194436/commits/9ee502b4e609332cc5a66860ff8321cf636ad689
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/apache-beam/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/apache-beam/default.nix b/pkgs/development/python-modules/apache-beam/default.nix
index 508d6670c6d2..fb019226fdd8 100644
--- a/pkgs/development/python-modules/apache-beam/default.nix
+++ b/pkgs/development/python-modules/apache-beam/default.nix
@@ -165,5 +165,7 @@ buildPythonPackage rec {
     homepage = "https://beam.apache.org/";
     license = licenses.asl20;
     maintainers = with maintainers; [ ndl ];
+    # ERROR: No matching distribution found for protobuf<4,>=3.12.2
+    broken = true; # at 2022-10-04
   };
 }
