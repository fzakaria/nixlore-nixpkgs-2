From: "David Arnold" <david.arnold@iohk.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python/hooks: add sourcing notice to python-relax-deps-hook
Date: Sun, 09 Jul 2023 20:13:36 +0000
Message-ID: <242529.patch.ff622600c0af@nixpkgs.nixlore.dev>
In-Reply-To: <242529@nixpkgs.nixlore.dev>
References: <242529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242529/commits/ff622600c0af94c77570c1c1350947778a6dbfdb
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/hooks/python-relax-deps-hook.sh         | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/interpreters/python/hooks/python-relax-deps-hook.sh b/pkgs/development/interpreters/python/hooks/python-relax-deps-hook.sh
index 3558920143c0..914348379f21 100644
--- a/pkgs/development/interpreters/python/hooks/python-relax-deps-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/python-relax-deps-hook.sh
@@ -41,6 +41,8 @@
 #
 # Currently unsupported: URL specs (foo @ https://example.com/a.zip).
 
+echo "Sourcing python-relax-deps-hook.sh"
+
 _pythonRelaxDeps() {
     local -r metadata_file="$1"
 
