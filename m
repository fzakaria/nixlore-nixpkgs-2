From: "Azat Bahawi" <azat@bahawi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] nheko: 0.10.0 -> 0.10.1-1
Date: Fri, 14 Oct 2022 17:02:57 +0000
Message-ID: <196019.patch.5614fb780ba4@nixpkgs.nixlore.dev>
In-Reply-To: <196019@nixpkgs.nixlore.dev>
References: <196019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196019/commits/5614fb780ba44e35a7fff27c58d4e001a9ebd0a2
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes a build failure https://hydra.nixos.org/build/190031815

(cherry picked from commit 8676f60f1f301981bb9a7cd347ea2e592c6f6494)
---
 .../networking/instant-messengers/nheko/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/nheko/default.nix b/pkgs/applications/networking/instant-messengers/nheko/default.nix
index d3a7abae8205..f3714b4fee97 100644
--- a/pkgs/applications/networking/instant-messengers/nheko/default.nix
+++ b/pkgs/applications/networking/instant-messengers/nheko/default.nix
@@ -33,13 +33,13 @@
 
 mkDerivation rec {
   pname = "nheko";
-  version = "0.10.0";
+  version = "0.10.1-1";
 
   src = fetchFromGitHub {
     owner = "Nheko-Reborn";
     repo = "nheko";
     rev = "v${version}";
-    sha256 = "sha256-JNAI1+GmRgee7bqeJi8JadV3W7vXMpEvvKqqinb97Ng=";
+    sha256 = "sha256-Bpf38BAGfvmVyrAptIsQ9HaRUopqvytko6unlWLooUo=";
   };
 
   nativeBuildInputs = [
