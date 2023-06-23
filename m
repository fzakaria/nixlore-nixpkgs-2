From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] wip bump patches
Date: Fri, 23 Jun 2023 05:09:05 +0000
Message-ID: <239291.patch.0121e8c0e6ea@nixpkgs.nixlore.dev>
In-Reply-To: <239291@nixpkgs.nixlore.dev>
References: <239291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239291/commits/0121e8c0e6ea0bc0b920c3b93305a6ad2273b5e8
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/pthreadpool/default.nix          | 4 ++--
 pkgs/development/libraries/science/math/xnnpack/default.nix | 6 +++---
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/pthreadpool/default.nix b/pkgs/development/libraries/pthreadpool/default.nix
index dad36627e9fe..63ef72974cbe 100644
--- a/pkgs/development/libraries/pthreadpool/default.nix
+++ b/pkgs/development/libraries/pthreadpool/default.nix
@@ -30,8 +30,8 @@ in
     src = fetchFromGitHub {
       owner = "Maratyszcza";
       repo = finalAttrs.pname;
-      rev = "edeb5d6b967bef092ff195ab40e216fa5ac11f61";
-      hash = "sha256-A5wPra4hkalizEHh/Rgga8itI4V1N7ZzascQ68ntXn4=";
+      rev = "0961e3449544d147a8486f43a3fdbb4e5d66e162";
+      hash = "sha256-IepLMbB0TILECDiFC7f2gdHoSVKvYRDDtRBHj2trdBE=";
     };
     patches = [
       (fetchpatch {
diff --git a/pkgs/development/libraries/science/math/xnnpack/default.nix b/pkgs/development/libraries/science/math/xnnpack/default.nix
index a6c088dbca5f..d72e9ad5c93d 100644
--- a/pkgs/development/libraries/science/math/xnnpack/default.nix
+++ b/pkgs/development/libraries/science/math/xnnpack/default.nix
@@ -27,13 +27,13 @@ in
     src = fetchFromGitHub {
       owner = "google";
       repo = finalAttrs.pname;
-      rev = "bc76fa1cd86ad73064241a257113a84e14bda1fe";
-      hash = "sha256-GHFi+v2rORu61V2d2oYQvAFXzrzeXOSnKjRRNvoo4bY=";
+      rev = "0961e3449544d147a8486f43a3fdbb4e5d66e162";
+      hash = "sha256-XX8L6OpksptB71DVjkYXRlwxR7TR4B5WWf4bldC1yG0=";
     };
     patches = [
       (fetchpatch {
         url = "https://github.com/google/XNNPACK/pull/5031.patch";
-        hash = "sha256-orYdannNK9yO+T+aKIWlXwodjVoBVRtuZ0cNdRB7AVo=";
+        hash = "sha256-lHIVi/6trStpTRVOYY1WcKFvTZQHHN6ft1gM7Twax5E=";
       })
     ];
     nativeBuildInputs = [
