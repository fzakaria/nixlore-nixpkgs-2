From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] python310Packages.python-debianbts: init at 3.2.3
Date: Tue, 16 Aug 2022 08:45:50 +0000
Message-ID: <186915.patch.ca15f35aebc1@nixpkgs.nixlore.dev>
In-Reply-To: <186915@nixpkgs.nixlore.dev>
References: <186915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186915/commits/ca15f35aebc12a925cb3980d798e2a3265c70381
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index babac819e633..93fb5c5b5ce2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8680,6 +8680,8 @@ in {
 
   python-dbusmock = callPackage ../development/python-modules/python-dbusmock { };
 
+  python-debianbts = callPackage ../development/python-modules/python-debianbts { };
+
   pythondialog = callPackage ../development/python-modules/pythondialog { };
 
   python-didl-lite = callPackage ../development/python-modules/python-didl-lite { };
