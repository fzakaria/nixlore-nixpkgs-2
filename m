From: "Timothy DeHerrera" <tim.deh@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] create-amis.sh: possible deprecation
Date: Thu, 11 Nov 2021 16:22:49 +0000
Message-ID: <145508.patch.ff3fd14d32e3@nixpkgs.nixlore.dev>
In-Reply-To: <145508@nixpkgs.nixlore.dev>
References: <145508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145508/commits/ff3fd14d32e304188bf21a167ea42cd729e9a94f
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f0aec20cd74d3080fdad4283aa103c10bc9bef38)
---
 nixos/maintainers/scripts/ec2/create-amis.sh | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/maintainers/scripts/ec2/create-amis.sh b/nixos/maintainers/scripts/ec2/create-amis.sh
index 1df27e2db55a..797fe03e2095 100755
--- a/nixos/maintainers/scripts/ec2/create-amis.sh
+++ b/nixos/maintainers/scripts/ec2/create-amis.sh
@@ -1,6 +1,9 @@
 #!/usr/bin/env nix-shell
 #!nix-shell -p awscli -p jq -p qemu -i bash
 # shellcheck shell=bash
+#
+# Future Deprecation?
+# This entire thing should probably be replaced with a generic terraform config
 
 # Uploads and registers NixOS images built from the
 # <nixos/release.nix> amazonImage attribute. Images are uploaded and
