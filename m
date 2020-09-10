From: "Kyle Wanzek" <kyle@bookbub.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/18] Try this
Date: Thu, 10 Sep 2020 14:14:12 +0000
Message-ID: <97663.patch.b3ebfd5df804@nixpkgs.nixlore.dev>
In-Reply-To: <97663@nixpkgs.nixlore.dev>
References: <97663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97663/commits/b3ebfd5df8042f8aaded6aa7c830db2647d1a4f3
X-GitHub-Login: kyle-bookbub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fbc3fb001b34..f0f80cbf100f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9835,7 +9835,7 @@ in
   python3Packages = python3.pkgs;
 
   pythonInterpreters = callPackage ./../development/interpreters/python {};
-  inherit (pythonInterpreters) python27 python35 python36 python37 python38 python39 python3Minimal pypy27 pypy36;
+  inherit (pythonInterpreters) python27 python35 python352 python36 python37 python38 python39 python3Minimal pypy27 pypy36;
 
   # Python package sets.
   python27Packages = lib.hiPrioSet (recurseIntoAttrs python27.pkgs);
