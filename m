From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] python3Packages.clickhouse-connect: remove extra comment characters
Date: Sun, 30 Jul 2023 10:10:35 +0000
Message-ID: <246170.patch.96d730707f62@nixpkgs.nixlore.dev>
In-Reply-To: <246170@nixpkgs.nixlore.dev>
References: <246170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246170/commits/96d730707f62ef6e8e39f2d5e706bec3f80293e1
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/clickhouse-connect/default.nix         | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/clickhouse-connect/default.nix b/pkgs/development/python-modules/clickhouse-connect/default.nix
index 64135775a462..e2a2915fe38b 100644
--- a/pkgs/development/python-modules/clickhouse-connect/default.nix
+++ b/pkgs/development/python-modules/clickhouse-connect/default.nix
@@ -3,22 +3,22 @@
 , fetchFromGitHub
 , pythonOlder
 , pytestCheckHook
-  ### build_requires
+  # build_requires
 , cython_3
-  ### install_requires
+  # install_requires
 , certifi
 , importlib-metadata
 , urllib3
 , pytz
 , zstandard
 , lz4
-  ### extras_require
+  # extras_require
 , sqlalchemy
 , numpy
 , pandas
 , pyarrow
 , orjson
-  ### not in tests_require, but should be
+  # not in tests_require, but should be
 , pytest-dotenv
 }:
 buildPythonPackage rec {
