From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixops_unstable: 2.0.0-pre (2022-02-21) -> 2.0.0-pre-d939c9b (2022-03-03)
Date: Thu, 03 Mar 2022 11:55:04 +0000
Message-ID: <162612.patch.e47e551964d5@nixpkgs.nixlore.dev>
In-Reply-To: <162612@nixpkgs.nixlore.dev>
References: <162612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162612/commits/e47e551964d5bf7f917d12145242fdb0f52bf4a0
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/nixops/poetry-git-overlay.nix          | 4 ++--
 pkgs/applications/networking/cluster/nixops/poetry.lock       | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/cluster/nixops/poetry-git-overlay.nix b/pkgs/applications/networking/cluster/nixops/poetry-git-overlay.nix
index f6f4f4b808ec..b5c9820bb315 100644
--- a/pkgs/applications/networking/cluster/nixops/poetry-git-overlay.nix
+++ b/pkgs/applications/networking/cluster/nixops/poetry-git-overlay.nix
@@ -5,8 +5,8 @@ self: super: {
     _: {
       src = pkgs.fetchgit {
         url = "https://github.com/NixOS/nixops.git";
-        rev = "e39404442531196853954820643407e8316cdf6e";
-        sha256 = "02pqvxxvg7psajxahvb3h2kjwsz1cpy3423cdm33a9klvmq5g4xl";
+        rev = "d939c9bcae184d10583bf48211739b5b6521fc64";
+        sha256 = "111wfph4c737xxs717pz8bnksp8zw0b6zv1il4zzq3fshv2ckd5c";
       };
     }
   );
diff --git a/pkgs/applications/networking/cluster/nixops/poetry.lock b/pkgs/applications/networking/cluster/nixops/poetry.lock
index be4e59d4b7d9..d42776a82eab 100644
--- a/pkgs/applications/networking/cluster/nixops/poetry.lock
+++ b/pkgs/applications/networking/cluster/nixops/poetry.lock
@@ -227,7 +227,7 @@ typing-extensions = "^3.7.4"
 type = "git"
 url = "https://github.com/NixOS/nixops.git"
 reference = "master"
-resolved_reference = "e39404442531196853954820643407e8316cdf6e"
+resolved_reference = "d939c9bcae184d10583bf48211739b5b6521fc64"
 
 [[package]]
 name = "nixops-aws"
