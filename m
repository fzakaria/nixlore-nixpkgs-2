From: "ckie" <git-525ff67@ckie.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pappl: 1.1.0 -> unstable-2022-05-04
Date: Wed, 04 May 2022 10:13:33 +0000
Message-ID: <171515.patch.d6e6a3b7c5f0@nixpkgs.nixlore.dev>
In-Reply-To: <171515@nixpkgs.nixlore.dev>
References: <171515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171515/commits/d6e6a3b7c5f0f0a86b940c6b335c86110b9e95cc
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/printing/pappl/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/printing/pappl/default.nix b/pkgs/applications/printing/pappl/default.nix
index 5df1d93f9c82..be109ef1a6ef 100644
--- a/pkgs/applications/printing/pappl/default.nix
+++ b/pkgs/applications/printing/pappl/default.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation rec {
   pname = "pappl";
-  version = "1.1.0";
+  version = "unstable-2022-05-04";
 
   src = fetchFromGitHub {
     owner = "michaelrsweet";
     repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-FsmR0fFb9bU9G3oUyJU1eDLcoZ6OQ2//TINlPrW6lU0=";
+    rev = "b09e21d62aabcb7344dc018fd9c340e76bc345c9";
+    sha256 = "sha256-m9tGD1SN15dxBiqYcEWFC+YfZXGsflrKaIhdeznt3r8=";
   };
 
   outputs = [ "out" "dev" ];
