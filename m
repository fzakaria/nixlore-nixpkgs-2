From: "Dominique Martinet" <asmadeus@codewreck.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ankisyncd: 1.1.3 -> 1.1.4
Date: Sun, 02 Apr 2023 13:32:09 +0000
Message-ID: <224366.patch.7fa321470335@nixpkgs.nixlore.dev>
In-Reply-To: <224366@nixpkgs.nixlore.dev>
References: <224366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224366/commits/7fa3214703352ebd39a800b7f79d6f30753e06e9
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/ankisyncd/Cargo.lock  | 2 +-
 pkgs/servers/ankisyncd/default.nix | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/ankisyncd/Cargo.lock b/pkgs/servers/ankisyncd/Cargo.lock
index cfbe4bfcf594..cc1b167ff19e 100644
--- a/pkgs/servers/ankisyncd/Cargo.lock
+++ b/pkgs/servers/ankisyncd/Cargo.lock
@@ -394,7 +394,7 @@ dependencies = [
 
 [[package]]
 name = "ankisyncd"
-version = "1.1.0"
+version = "1.1.4"
 dependencies = [
  "actix-multipart",
  "actix-web",
diff --git a/pkgs/servers/ankisyncd/default.nix b/pkgs/servers/ankisyncd/default.nix
index 6e0f0ebd5418..cc3ae1c6ad72 100644
--- a/pkgs/servers/ankisyncd/default.nix
+++ b/pkgs/servers/ankisyncd/default.nix
@@ -2,7 +2,7 @@
 
 let
   pname = "ankisyncd";
-  version = "1.1.3";
+  version = "1.1.4";
 
   # anki-sync-server-rs expects anki sources in the 'anki' folder
   # of its own source tree, with a patch applied (mostly to make
@@ -12,7 +12,7 @@ let
       owner = "ankicommunity";
       repo = "anki-sync-server-rs";
       rev = version;
-      hash = "sha256-y7X4jsPBykdpWXXaybdy6+XL3F2wZ9c9NvFornCes3M=";
+      hash = "sha256-iL4lJJAV4SrNeRX3s0ZpJ//lrwoKjLsltlX4d2wP6O0=";
     };
   } ''
     cp -r "$src/." "$out"
