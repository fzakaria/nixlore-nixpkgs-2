From: "Adam Joseph" <54836058+amjoseph-nixpkgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/tools/networking/nmh/default.nix
Date: Tue, 03 Jan 2023 06:02:31 +0000
Message-ID: <208848.patch.bece4931b53c@nixpkgs.nixlore.dev>
In-Reply-To: <208848@nixpkgs.nixlore.dev>
References: <208848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208848/commits/bece4931b53c901bbe6aa34b5c84a4782de5fabd
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Anderson Torres <torres.anderson.85@protonmail.com>
---
 pkgs/tools/networking/nmh/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/networking/nmh/default.nix b/pkgs/tools/networking/nmh/default.nix
index 68dd412dff46..23c3efbbf313 100644
--- a/pkgs/tools/networking/nmh/default.nix
+++ b/pkgs/tools/networking/nmh/default.nix
@@ -16,7 +16,6 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-
   pname = "nmh";
   version = "1.7.1";
   src = fetchFromSavannah {
