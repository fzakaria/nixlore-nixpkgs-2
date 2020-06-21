From: "Martin Milata" <martin@martinmilata.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.mautrix: 0.5.4 -> 0.5.7
Date: Sun, 21 Jun 2020 18:47:04 +0000
Message-ID: <91248.patch.8c3ec36de03b@nixpkgs.nixlore.dev>
In-Reply-To: <91248@nixpkgs.nixlore.dev>
References: <91248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91248/commits/8c3ec36de03b674fed3d252a5e9b613038b20994
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mautrix/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mautrix/default.nix b/pkgs/development/python-modules/mautrix/default.nix
index 362e34157676..01cabdd9b32d 100644
--- a/pkgs/development/python-modules/mautrix/default.nix
+++ b/pkgs/development/python-modules/mautrix/default.nix
@@ -4,11 +4,11 @@
 
 buildPythonPackage rec {
   pname = "mautrix";
-  version = "0.5.4";
+  version = "0.5.7";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "0csvk3y0y2r9gnfqj91fiqprgp8dxiv4n80b6myraab5s7zn1mvv";
+    sha256 = "0czymj9k9faky4dyrbxpr8rfrsb28xz9c0p66dcxvchk3m3ac49k";
   };
 
   propagatedBuildInputs = [
