From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.snowflake-sqlalchemy: add pythonImportsCheck
Date: Sat, 26 Sep 2020 23:23:40 +0000
Message-ID: <98897.patch.4fb8141281e9@nixpkgs.nixlore.dev>
In-Reply-To: <98897@nixpkgs.nixlore.dev>
References: <98897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98897/commits/4fb8141281e9cd4ae182e69a4db6bcb42b93968f
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

better than nothing

(cherry picked from commit 70ae442fcfcb5eaf21ed1c2c82c17f11eedfa13e)
---
 .../development/python-modules/snowflake-sqlalchemy/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/snowflake-sqlalchemy/default.nix b/pkgs/development/python-modules/snowflake-sqlalchemy/default.nix
index 4a44c3207058..0eb0b6bebec6 100644
--- a/pkgs/development/python-modules/snowflake-sqlalchemy/default.nix
+++ b/pkgs/development/python-modules/snowflake-sqlalchemy/default.nix
@@ -19,6 +19,8 @@ buildPythonPackage rec {
     snowflake-connector-python
   ];
 
+  pythonImportsCheck = [ "snowflake.sqlalchemy" ];
+
   meta = with lib; {
     description = "Snowflake SQLAlchemy Dialect";
     homepage = "https://www.snowflake.net/";
