From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openvswitch: 3.0.3 -> 3.0.4
Date: Thu, 04 May 2023 21:59:39 +0000
Message-ID: <229998.patch.766cdb6c2002@nixpkgs.nixlore.dev>
In-Reply-To: <229998@nixpkgs.nixlore.dev>
References: <229998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229998/commits/766cdb6c2002d9b2f9a2fbb540ef96455e45a393
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.openvswitch.org/releases/NEWS-3.0.4.txt
https://mail.openvswitch.org/pipermail/ovs-announce/2023-April/000316.html
https://mail.openvswitch.org/pipermail/ovs-announce/2023-April/000318.html

Fixes: CVE-2023-1668
---
 pkgs/os-specific/linux/openvswitch/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/openvswitch/default.nix b/pkgs/os-specific/linux/openvswitch/default.nix
index 3fc597beaab3..f1d23b26fadf 100644
--- a/pkgs/os-specific/linux/openvswitch/default.nix
+++ b/pkgs/os-specific/linux/openvswitch/default.nix
@@ -1,4 +1,4 @@
 import ./generic.nix {
-  version = "3.0.3";
-  hash = "sha256-9QZlCnbx8s7737WD80NBIQLxcKvFXG/4dWd5Jrm9lGM=";
+  version = "3.0.4";
+  hash = "sha256-jbvsYpGTToecJDI47b+QjLhPBDYEAG3AWIqJdCYWCrE=";
 }
