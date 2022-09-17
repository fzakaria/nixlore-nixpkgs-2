From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.korean-lunar-calendar: 0.2.1 -> 0.3.1
Date: Sat, 17 Sep 2022 04:32:40 +0000
Message-ID: <191606.patch.7462e7a9e543@nixpkgs.nixlore.dev>
In-Reply-To: <191606@nixpkgs.nixlore.dev>
References: <191606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191606/commits/7462e7a9e5437d28d1385f2bcc3fd6d9aedcb81a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/korean-lunar-calendar/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/korean-lunar-calendar/default.nix b/pkgs/development/python-modules/korean-lunar-calendar/default.nix
index a1b22a727ad8..c4a1672dd5e1 100644
--- a/pkgs/development/python-modules/korean-lunar-calendar/default.nix
+++ b/pkgs/development/python-modules/korean-lunar-calendar/default.nix
@@ -5,12 +5,12 @@
 
 buildPythonPackage rec {
   pname = "korean-lunar-calendar";
-  version = "0.2.1";
+  version = "0.3.1";
 
   src = fetchPypi {
     inherit version;
     pname = "korean_lunar_calendar";
-    sha256 = "0p97r21298ipgvsqh978aq2n6cvybzp8bskcvj15mm1f76qm9khj";
+    sha256 = "sha256-6yxIUSSgYQFpJr3qbYnv35uf2/FttViVts8eW+wXuFc=";
   };
 
   # no real tests
