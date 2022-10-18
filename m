From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/file-managers/lf/default.nix
Date: Tue, 18 Oct 2022 15:51:30 +0000
Message-ID: <196614.patch.9252229990ff@nixpkgs.nixlore.dev>
In-Reply-To: <196614@nixpkgs.nixlore.dev>
References: <196614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196614/commits/9252229990ff7b4da6fe67e338f38ca7d9e60716
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/file-managers/lf/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/file-managers/lf/default.nix b/pkgs/applications/file-managers/lf/default.nix
index 731a2a219f23..faff30377950 100644
--- a/pkgs/applications/file-managers/lf/default.nix
+++ b/pkgs/applications/file-managers/lf/default.nix
@@ -1,8 +1,8 @@
 { lib
 , stdenv
-,buildGoModule
-,fetchFromGitHub
-,installShellFiles
+, buildGoModule
+, fetchFromGitHub
+, installShellFiles
 }:
 
 buildGoModule rec {
