From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.nbclient: 0.6.8 -> 0.7.2
Date: Tue, 29 Nov 2022 16:34:13 +0000
Message-ID: <203626.patch.96c0bdf1a737@nixpkgs.nixlore.dev>
In-Reply-To: <203626@nixpkgs.nixlore.dev>
References: <203626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203626/commits/96c0bdf1a73708d9992ef6a6ae4c5c4ebede56f7
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nbclient/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/nbclient/default.nix b/pkgs/development/python-modules/nbclient/default.nix
index 6f0d85ff9203..e5e19c0a42a1 100644
--- a/pkgs/development/python-modules/nbclient/default.nix
+++ b/pkgs/development/python-modules/nbclient/default.nix
@@ -5,6 +5,7 @@
 , ipykernel
 , ipywidgets
 , jupyter-client
+, jupyter_core
 , lib
 , nbconvert
 , nbformat
@@ -41,6 +42,7 @@ let nbclient = buildPythonPackage rec {
     nbformat
     nest-asyncio
     jupyter-client
+    jupyter_core
   ];
 
   # circular dependencies if enabled by default
