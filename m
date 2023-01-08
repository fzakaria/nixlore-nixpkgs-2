From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.internetarchive: add format attribute
Date: Sun, 08 Jan 2023 00:02:45 +0000
Message-ID: <209596.patch.356befdc42ea@nixpkgs.nixlore.dev>
In-Reply-To: <209596@nixpkgs.nixlore.dev>
References: <209596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209596/commits/356befdc42ea173954be3e0cf0f241ff8d0a5674
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/internetarchive/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/internetarchive/default.nix b/pkgs/development/python-modules/internetarchive/default.nix
index 06a5c343c920..6aef124fc714 100644
--- a/pkgs/development/python-modules/internetarchive/default.nix
+++ b/pkgs/development/python-modules/internetarchive/default.nix
@@ -18,6 +18,8 @@ buildPythonPackage rec {
   pname = "internetarchive";
   version = "3.2.0";
 
+  format = "setuptools";
+
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
