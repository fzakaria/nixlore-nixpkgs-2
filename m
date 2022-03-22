From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/development/python-modules/ansible-doctor/default.nix
Date: Tue, 22 Mar 2022 15:10:11 +0000
Message-ID: <165289.patch.0ef218c4a12d@nixpkgs.nixlore.dev>
In-Reply-To: <165289@nixpkgs.nixlore.dev>
References: <165289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165289/commits/0ef218c4a12d3bd411a81902a56822a4e0850148
X-GitHub-Login: tboerger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ansible-doctor/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/ansible-doctor/default.nix b/pkgs/development/python-modules/ansible-doctor/default.nix
index 09ed4cb5ed28..4792712f41e9 100644
--- a/pkgs/development/python-modules/ansible-doctor/default.nix
+++ b/pkgs/development/python-modules/ansible-doctor/default.nix
@@ -9,6 +9,7 @@
 , environs
 , jinja2
 , jsonschema
+, nested-lookup
 , pathspec
 , poetry-core
 , python-json-logger
