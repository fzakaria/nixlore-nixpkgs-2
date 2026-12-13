From: "staticdev" <staticdev-support@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bazarr: add staticdev as maintainer
Date: Sun, 13 Dec 2026 14:21:12 +0000
Message-ID: <601872.patch.0d10ab123a30@nixpkgs.nixlore.dev>
In-Reply-To: <601872@nixpkgs.nixlore.dev>
References: <601872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601872/commits/0d10ab123a30973e1c47357c163e573911234bbe
X-GitHub-Login: staticdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bazarr/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ba/bazarr/package.nix b/pkgs/by-name/ba/bazarr/package.nix
index 18c7fa8a8409..7c12627a059d 100644
--- a/pkgs/by-name/ba/bazarr/package.nix
+++ b/pkgs/by-name/ba/bazarr/package.nix
@@ -120,6 +120,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     maintainers = with lib.maintainers; [
       connor-grady
       diogotcorreia
+      staticdev
     ];
     mainProgram = "bazarr";
     platforms = lib.platforms.unix;
