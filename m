From: "jaudiger" <jeremy.audiger@ioterop.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] chore: update 'sha256' to 'hash'
Date: Wed, 30 Aug 2023 20:26:19 +0000
Message-ID: <252429.patch.930eac36f76d@nixpkgs.nixlore.dev>
In-Reply-To: <252429@nixpkgs.nixlore.dev>
References: <252429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252429/commits/930eac36f76d552e2e6c0d17df77ab6f5716be5c
X-GitHub-Login: jaudiger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: jaudiger <jeremy.audiger@ioterop.com>
---
 pkgs/applications/networking/cluster/helm/plugins/helm-s3.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/cluster/helm/plugins/helm-s3.nix b/pkgs/applications/networking/cluster/helm/plugins/helm-s3.nix
index 79daed87e7561..56491ac681160 100644
--- a/pkgs/applications/networking/cluster/helm/plugins/helm-s3.nix
+++ b/pkgs/applications/networking/cluster/helm/plugins/helm-s3.nix
@@ -8,10 +8,10 @@ buildGoModule rec {
     owner = "hypnoglow";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-81Rzqu2fj6xSZbKvAhHzaGnr/3ACZvqJhYe+6Vyc0qk=";
+    hash = "sha256-81Rzqu2fj6xSZbKvAhHzaGnr/3ACZvqJhYe+6Vyc0qk=";
   };
 
-  vendorSha256 = "sha256-Jvfl0sdZXV497RIgoZUJD0zK/pXK6yeAnuSdq42nky8=";
+  vendorHash = "sha256-Jvfl0sdZXV497RIgoZUJD0zK/pXK6yeAnuSdq42nky8=";
 
   # NOTE: Remove the install and upgrade hooks.
   postPatch = ''
