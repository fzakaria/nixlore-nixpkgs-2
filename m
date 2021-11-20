From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/desktops/cdesktopenv/default.nix
Date: Sat, 20 Nov 2021 11:50:59 +0000
Message-ID: <146750.patch.a1fb44669733@nixpkgs.nixlore.dev>
In-Reply-To: <146750@nixpkgs.nixlore.dev>
References: <146750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146750/commits/a1fb44669733b90504bbc4cc00de2551bd21ea49
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/cdesktopenv/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/cdesktopenv/default.nix b/pkgs/desktops/cdesktopenv/default.nix
index fda337cdb70a..7715f4f232ad 100644
--- a/pkgs/desktops/cdesktopenv/default.nix
+++ b/pkgs/desktops/cdesktopenv/default.nix
@@ -31,7 +31,7 @@ in stdenv.mkDerivation rec {
     ./0001-all-remove-deprecated-sys_errlist-and-replace-with-A.patch
 
     (fetchpatch {
-      name ="binutils-2.36.patch";
+      name = "binutils-2.36.patch";
       url = "https://github.com/cdesktopenv/cde/commit/0b7849e210a99a413ddeb52a0eb5aef9a08504a0.patch";
       sha256 = "0wlhs617hws3rwln9v74y1nw27n3pp7jkpnxlala7k5y64506ipj";
       stripLen = 1;
