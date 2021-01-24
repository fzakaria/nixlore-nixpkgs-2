From: "Phillip Cloud" <cloud@standard.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nomad-driver-podman: remove unused inputs
Date: Sun, 24 Jan 2021 15:33:19 +0000
Message-ID: <110701.patch.79a6a2cbc0b2@nixpkgs.nixlore.dev>
In-Reply-To: <110701@nixpkgs.nixlore.dev>
References: <110701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110701/commits/79a6a2cbc0b20973391dc2c86e646e7328f25bd2
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/nomad-driver-podman/default.nix          | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/nomad-driver-podman/default.nix b/pkgs/applications/networking/cluster/nomad-driver-podman/default.nix
index fad83bb3dbf8..cfa8d6fc674b 100644
--- a/pkgs/applications/networking/cluster/nomad-driver-podman/default.nix
+++ b/pkgs/applications/networking/cluster/nomad-driver-podman/default.nix
@@ -1,4 +1,4 @@
-{ lib , buildGoModule , fetchFromGitHub, procps, podman }:
+{ lib, buildGoModule, fetchFromGitHub }:
 
 buildGoModule rec {
   pname = "nomad-driver-podman";
