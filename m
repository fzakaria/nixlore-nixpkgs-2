From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python310Packages.kbcstorage: add changelog to meta
Date: Sat, 25 Feb 2023 06:34:30 +0000
Message-ID: <218172.patch.d25023bdc029@nixpkgs.nixlore.dev>
In-Reply-To: <218172@nixpkgs.nixlore.dev>
References: <218172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218172/commits/d25023bdc029e2cba8a5643df7e57602bf7b702d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/kbcstorage/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/kbcstorage/default.nix b/pkgs/development/python-modules/kbcstorage/default.nix
index fa984230a96d..9fe883a6b50f 100644
--- a/pkgs/development/python-modules/kbcstorage/default.nix
+++ b/pkgs/development/python-modules/kbcstorage/default.nix
@@ -24,7 +24,7 @@ buildPythonPackage rec {
       owner = "keboola";
       repo = pname;
       rev = "refs/tags/${version}";
-      sha256 = "sha256-79v9quhzeNRXcm6Z7BhD76lTZtw+Z0T1yK3zhrdreXw=";
+      hash = "sha256-79v9quhzeNRXcm6Z7BhD76lTZtw+Z0T1yK3zhrdreXw=";
     };
 
     SETUPTOOLS_SCM_PRETEND_VERSION = version;
@@ -58,6 +58,7 @@ buildPythonPackage rec {
     meta = with lib; {
       description = "Keboola Connection Storage API client";
       homepage = "https://github.com/keboola/sapi-python-client";
+      changelog = "https://github.com/keboola/sapi-python-client/releases/tag/${version}";
       maintainers = with maintainers; [ mrmebelman ];
       license = licenses.mit;
     };
