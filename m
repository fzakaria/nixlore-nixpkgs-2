From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/networking/cluster/kn/default.nix
Date: Sun, 17 Oct 2021 00:05:32 +0000
Message-ID: <141928.patch.3575f790b295@nixpkgs.nixlore.dev>
In-Reply-To: <141928@nixpkgs.nixlore.dev>
References: <141928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141928/commits/3575f790b295c11739f3629aa5a2a3d2f81d35a9
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/kn/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/cluster/kn/default.nix b/pkgs/applications/networking/cluster/kn/default.nix
index 23d4f3501b35..a41c3c0ad35b 100644
--- a/pkgs/applications/networking/cluster/kn/default.nix
+++ b/pkgs/applications/networking/cluster/kn/default.nix
@@ -11,12 +11,12 @@ buildGoModule rec {
     sha256 = "sha256-hquxv1BluR535WvMtJlVyP7JuARDNGDjPAbdSSj2juo=";
   };
 
-  nativeBuildInputs = [ installShellFiles ];
-
   vendorSha256 = null;
 
   subPackages = [ "cmd/kn" ];
 
+  nativeBuildInputs = [ installShellFiles ];
+
   ldflags = [
     "-X knative.dev/client/pkg/kn/commands/version.Version=v${version}"
     "-X knative.dev/client/pkg/kn/commands/version.VersionEventing=v${version}"
