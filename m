From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pdisk: Enable structured attrs
Date: Sat, 12 Dec 2026 23:48:33 +0000
Message-ID: <601600.patch.b40f7246cfa4@nixpkgs.nixlore.dev>
In-Reply-To: <601600@nixpkgs.nixlore.dev>
References: <601600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601600/commits/b40f7246cfa4ef9d6aee70724ab435532328103a
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdisk/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pd/pdisk/package.nix b/pkgs/by-name/pd/pdisk/package.nix
index b64ce756d023..23722985edef 100644
--- a/pkgs/by-name/pd/pdisk/package.nix
+++ b/pkgs/by-name/pd/pdisk/package.nix
@@ -10,6 +10,8 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "pdisk";
   version = "0.10";
 
+  __structuredAttrs = true;
+
   # Official source upload
   src = fetchFromGitHub {
     owner = "apple-oss-distributions";
