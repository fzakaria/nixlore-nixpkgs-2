From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] DO NOT MERGE: this just to get ofborg to prove hydra wrong
Date: Wed, 30 Mar 2022 21:35:19 +0000
Message-ID: <166484.patch.55bfef5e6a99@nixpkgs.nixlore.dev>
In-Reply-To: <166484@nixpkgs.nixlore.dev>
References: <166484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166484/commits/55bfef5e6a99e5f74a0d76017edc8ae6dae04f1c
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 33c961448916..ddb9f261d9a0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -35080,4 +35080,6 @@ with pkgs;
   honeytail = callPackage ../servers/tracing/honeycomb/honeytail { };
 
   honeyvent = callPackage ../servers/tracing/honeycomb/honeyvent { };
+
+  this-is-a-kludge = (import ../stdenv/linux/make-bootstrap-tools-cross.nix { }).mips64el-linux-gnuabi64.build;
 }
