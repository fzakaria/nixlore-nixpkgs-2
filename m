From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.nbconvert: actually switch to mistune2
Date: Mon, 22 Aug 2022 09:17:55 +0000
Message-ID: <187839.patch.32e0e57d882f@nixpkgs.nixlore.dev>
In-Reply-To: <187839@nixpkgs.nixlore.dev>
References: <187839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187839/commits/32e0e57d882f8c8f3461b01736025a77bc5a30c8
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change is also needed on stable because `mistune` points to
`mistune_0_8` rather than `mistune_2_0`.

(cherry picked from commit 44e9fe817d0f2a1b2fcf211a62e4a0b8ddf5de61)
---
 pkgs/development/python-modules/nbconvert/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nbconvert/default.nix b/pkgs/development/python-modules/nbconvert/default.nix
index 82d3aad69626..a4b7e3c451f4 100644
--- a/pkgs/development/python-modules/nbconvert/default.nix
+++ b/pkgs/development/python-modules/nbconvert/default.nix
@@ -9,7 +9,7 @@
 , jupyterlab-pygments
 , lib
 , markupsafe
-, mistune
+, mistune_2_0
 , nbclient
 , pandocfilters
 , pyppeteer
@@ -56,7 +56,7 @@ buildPythonPackage rec {
     jinja2
     jupyterlab-pygments
     markupsafe
-    mistune
+    mistune_2_0
     nbclient
     pandocfilters
     tinycss2
