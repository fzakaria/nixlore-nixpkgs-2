From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tests: add myself to maintainers of erofs test
Date: Tue, 04 Jul 2023 15:31:17 +0000
Message-ID: <241506.patch.ed468c7c95c9@nixpkgs.nixlore.dev>
In-Reply-To: <241506@nixpkgs.nixlore.dev>
References: <241506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241506/commits/ed468c7c95c94e9f25c1d3c8a7940a00da0e00da
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/non-default-filesystems.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/non-default-filesystems.nix b/nixos/tests/non-default-filesystems.nix
index 1b19524be1b6..08a17107dd2f 100644
--- a/nixos/tests/non-default-filesystems.nix
+++ b/nixos/tests/non-default-filesystems.nix
@@ -94,6 +94,8 @@ with pkgs.lib;
     makeTest {
       name = "non-default-filesystems-erofs";
 
+      meta.maintainers = with maintainers; [ nikstur ];
+
       nodes.machine = _: {
         virtualisation.qemu.drives = [{
           name = "non-default-filesystem";
