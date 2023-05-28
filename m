From: "Stefan Schroeder" <ondekoza@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] Update pkgs/tools/misc/ttfsample/default.nix
Date: Sun, 28 May 2023 18:18:11 +0000
Message-ID: <234661.patch.3840d8a06256@nixpkgs.nixlore.dev>
In-Reply-To: <234661@nixpkgs.nixlore.dev>
References: <234661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234661/commits/3840d8a0625683f75185e6cdd6e1d692e149fb18
X-GitHub-Login: StefanSchroeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Alexander Groleau <alex@proof.construction>
---
 pkgs/tools/misc/ttfsample/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/ttfsample/default.nix b/pkgs/tools/misc/ttfsample/default.nix
index 8d52b222dd9a..4f5e2145903c 100644
--- a/pkgs/tools/misc/ttfsample/default.nix
+++ b/pkgs/tools/misc/ttfsample/default.nix
@@ -1,4 +1,6 @@
-{ buildGoModule , fetchFromGitHub , lib
+{ lib
+, buildGoModule
+, fetchFromGitHub
 }:
 buildGoModule rec {
         pname = "ttfsample";
