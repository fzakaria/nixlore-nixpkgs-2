From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/tools/networking/openssh/copyid.nix
Date: Fri, 04 Dec 2020 17:35:31 +0000
Message-ID: <105896.patch.858461a04545@nixpkgs.nixlore.dev>
In-Reply-To: <105896@nixpkgs.nixlore.dev>
References: <105896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105896/commits/858461a04545d3946d0aabb3336db695da690119
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/openssh/copyid.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/openssh/copyid.nix b/pkgs/tools/networking/openssh/copyid.nix
index 403a0d18d723..71baa6a23f1f 100644
--- a/pkgs/tools/networking/openssh/copyid.nix
+++ b/pkgs/tools/networking/openssh/copyid.nix
@@ -1,7 +1,6 @@
-{ runCommandNoCC, installShellFiles, openssh }:
+{ runCommandNoCC, openssh }:
 
 runCommandNoCC "ssh-copy-id-${openssh.version}" {
-  nativeBuildInputs = [ installShellFiles ];
   meta = openssh.meta // {
     description = "A tool to copy SSH public keys to a remote machine";
     priority = (openssh.meta.priority or 0) - 1;
