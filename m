From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] chore: use nix-shell and add gh
Date: Thu, 13 Jan 2022 12:18:57 +0000
Message-ID: <154880.patch.0ab0189df73d@nixpkgs.nixlore.dev>
In-Reply-To: <154880@nixpkgs.nixlore.dev>
References: <154880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154880/commits/0ab0189df73d3eff7f632d9c3fec979a4de6bf5f
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/pulumi/update.sh | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/admin/pulumi/update.sh b/pkgs/tools/admin/pulumi/update.sh
index 5395fa20a1ef..fdadae6134ac 100755
--- a/pkgs/tools/admin/pulumi/update.sh
+++ b/pkgs/tools/admin/pulumi/update.sh
@@ -1,4 +1,6 @@
-#!/usr/bin/env bash
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p gh
+# shellcheck shell=bash
 # Bash 3 compatible for Darwin
 
 # Version of Pulumi from
