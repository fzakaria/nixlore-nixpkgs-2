From: =?utf-8?q?Alejandro_S=C3=A1nchez_Medina?= <alejandrosanchzmedina@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] sphinx-sitemap: add changelog
Date: Tue, 10 Oct 2023 18:50:26 +0000
Message-ID: <260274.patch.e7b910afd78f@nixpkgs.nixlore.dev>
In-Reply-To: <260274@nixpkgs.nixlore.dev>
References: <260274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260274/commits/e7b910afd78f322b82feb023156faecd66eec8d2
X-GitHub-Login: alejandrosame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Martin Weinelt <mweinelt@users.noreply.github.com>
---
 pkgs/development/python-modules/sphinx-sitemap/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/sphinx-sitemap/default.nix b/pkgs/development/python-modules/sphinx-sitemap/default.nix
index 87c1644d7781..9f8a76d83d0c 100644
--- a/pkgs/development/python-modules/sphinx-sitemap/default.nix
+++ b/pkgs/development/python-modules/sphinx-sitemap/default.nix
@@ -31,6 +31,7 @@ buildPythonPackage {
   '';
 
   meta = with lib; {
+    changelog = "https://github.com/jdillard/sphinx-sitemap/releases/tag/v${version}";
     description = "Sitemap generator for Sphinx";
     homepage = "https://github.com/jdillard/sphinx-sitemap";
     maintainers = with maintainers; [ alejandrosame ];
