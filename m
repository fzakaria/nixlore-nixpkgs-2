From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] door-knocker: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 23:06:49 +0000
Message-ID: <601581.patch.c2824f292075@nixpkgs.nixlore.dev>
In-Reply-To: <601581@nixpkgs.nixlore.dev>
References: <601581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601581/commits/c2824f2920752b2d32d3a57a2bcc4dbd1fcd9775
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/door-knocker/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/do/door-knocker/package.nix b/pkgs/by-name/do/door-knocker/package.nix
index f962ef88a608..8ee2fd76553d 100644
--- a/pkgs/by-name/do/door-knocker/package.nix
+++ b/pkgs/by-name/do/door-knocker/package.nix
@@ -24,6 +24,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-h7wDJRePWUZ/oHdkSXLFcDWau1K8Yof9pQXFjexZxbA=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     meson
     ninja
