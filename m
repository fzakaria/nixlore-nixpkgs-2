From: "Ana Hobden" <operator@hoverbear.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flyctl: 0.0.559 -> 0.1.0
Date: Tue, 09 May 2023 17:57:56 +0000
Message-ID: <230918.patch.81a018623530@nixpkgs.nixlore.dev>
In-Reply-To: <230918@nixpkgs.nixlore.dev>
References: <230918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230918/commits/81a018623530130e9d2e8799a11c8c9e5b2499a6
X-GitHub-Login: Hoverbear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/flyctl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/web/flyctl/default.nix b/pkgs/development/web/flyctl/default.nix
index cd4f1238e0f2..9b6cd1d55bb0 100644
--- a/pkgs/development/web/flyctl/default.nix
+++ b/pkgs/development/web/flyctl/default.nix
@@ -2,13 +2,13 @@
 
 buildGoModule rec {
   pname = "flyctl";
-  version = "0.0.559";
+  version = "0.1.0";
 
   src = fetchFromGitHub {
     owner = "superfly";
     repo = "flyctl";
     rev = "v${version}";
-    hash = "sha256-pvIh5eECKyK+xa9HV6oGF6X10xfJOYfyOufalvmfFv8=";
+    hash = "sha256-QkUNEdoCrnpDPM20nQTafpzxTb3RhgBVEjBNJu49r0g=";
   };
 
   vendorHash = "sha256-5UXq22ea+m2KJ+XX/MLu/vDk3B4M+og0ws+p9bDuIxk=";
