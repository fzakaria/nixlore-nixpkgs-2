From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vitejs: 8.4.1 -> 8.4.2
Date: Sun, 13 Dec 2026 02:55:34 +0000
Message-ID: <601647.patch.ecaef0349408@nixpkgs.nixlore.dev>
In-Reply-To: <601647@nixpkgs.nixlore.dev>
References: <601647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601647/commits/ecaef0349408b8bbd17d6ea169110ba895daf24a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vitejs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vi/vitejs/package.nix b/pkgs/by-name/vi/vitejs/package.nix
index c663d4527969..61149e23c320 100644
--- a/pkgs/by-name/vi/vitejs/package.nix
+++ b/pkgs/by-name/vi/vitejs/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vitejs";
-  version = "8.4.1";
+  version = "8.4.2";
 
   src = fetchFromGitHub {
     owner = "vitejs";
     repo = "vite";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-msKMVg3+trO2SuUIlUGuHzqS3S2jUOey1sIaEQQeQ1U=";
+    hash = "sha256-y0BByEueKLOTxqlSB390ro7tXJNpoWGQKS+br6VEY9w=";
   };
 
   nativeBuildInputs = [
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     pnpm = pnpm_12;
     fetcherVersion = 5;
-    hash = "sha256-DSYbfF5BUJH4jNmxH6/+7YtPf8JxZ9fOj9J0Wem+13o=";
+    hash = "sha256-3tM5yIqe6vkyxL8Gj+xceGg8R0N1guBwS8gd1ZJqGpA=";
   };
 
   buildPhase = ''
