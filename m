From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update pkgs/development/python-modules/git-filter-repo/default.nix
Date: Fri, 25 Sep 2020 17:47:16 +0000
Message-ID: <98773.patch.4645c08db1ca@nixpkgs.nixlore.dev>
In-Reply-To: <98773@nixpkgs.nixlore.dev>
References: <98773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98773/commits/4645c08db1ca91d7842943f807f6976dc17bf235
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jon <jonringer@users.noreply.github.com>
---
 pkgs/development/python-modules/git-filter-repo/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/git-filter-repo/default.nix b/pkgs/development/python-modules/git-filter-repo/default.nix
index 2029b3b3c634..bb69c8b6ff98 100644
--- a/pkgs/development/python-modules/git-filter-repo/default.nix
+++ b/pkgs/development/python-modules/git-filter-repo/default.nix
@@ -3,6 +3,7 @@
 buildPythonPackage rec {
   pname = "git-filter-repo";
   version = "2.28.0";
+  disabled = isPy27;
 
   src = fetchPypi {
     inherit pname version;
