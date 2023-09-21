From: "Will Leinweber" <will@bitfission.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] heroku: 8.4.3 -> 8.7.1
Date: Thu, 21 Sep 2023 10:11:51 +0000
Message-ID: <256471.patch.cafee671937d@nixpkgs.nixlore.dev>
In-Reply-To: <256471@nixpkgs.nixlore.dev>
References: <256471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256471/commits/cafee671937d65c8ba2dd91e75c01b4d088c458e
X-GitHub-Login: will
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/heroku/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/heroku/default.nix b/pkgs/development/tools/heroku/default.nix
index babba0a542c6..090e5fa8fd7d 100644
--- a/pkgs/development/tools/heroku/default.nix
+++ b/pkgs/development/tools/heroku/default.nix
@@ -3,9 +3,9 @@
 let
   # version and commit pairs can be found in the URLs at
   # https://cli-assets.heroku.com/versions/heroku-linux-x64-tar-xz.json
-  version = "8.4.3";
-  commit = "8226515";
-  hash = "sha256-G3WlHEV3qGMDH9vVu7PU33JUOAyLryW/Xm0fejn5F58=";
+  version = "8.7.1";
+  commit = "3f5e369";
+  hash = "sha256-3pCutQBS8N1Yw4JKTvU046UrOxBi0wLRQywxwezAEeU";
 in
 stdenv.mkDerivation {
   pname = "heroku";
