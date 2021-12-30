From: "lutzmor" <moritz.lutz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] fix for broken build of jetbrains sdk on darwin
Date: Thu, 30 Dec 2021 15:09:44 +0000
Message-ID: <152723.patch.46e2832977e8@nixpkgs.nixlore.dev>
In-Reply-To: <152723@nixpkgs.nixlore.dev>
References: <152723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152723/commits/46e2832977e88fc2bc876118ff1ecececceae887
X-GitHub-Login: lutzmor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a4dc6591c158..f286f59dc9b3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1,4 +1,4 @@
-\/* The top-level package collection of nixpkgs.
+/* The top-level package collection of nixpkgs.
  * It is sorted by categories corresponding to the folder names
  * in the /pkgs folder. Inside the categories packages are roughly
  * sorted by alphabet, but strict sorting has been long lost due
