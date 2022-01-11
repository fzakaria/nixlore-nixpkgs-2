From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/doc: remove mention of test log
Date: Tue, 11 Jan 2022 02:37:11 +0000
Message-ID: <154390.patch.56e1d4d2aa9b@nixpkgs.nixlore.dev>
In-Reply-To: <154390@nixpkgs.nixlore.dev>
References: <154390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154390/commits/56e1d4d2aa9b8e230b37fdd0a2dce819598398c3
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../doc/manual/development/running-nixos-tests.section.md  | 7 +------
 .../from_md/development/running-nixos-tests.section.xml    | 5 +----
 2 files changed, 2 insertions(+), 10 deletions(-)

diff --git a/nixos/doc/manual/development/running-nixos-tests.section.md b/nixos/doc/manual/development/running-nixos-tests.section.md
index d6a456f01883..dbca34b469aa 100644
--- a/nixos/doc/manual/development/running-nixos-tests.section.md
+++ b/nixos/doc/manual/development/running-nixos-tests.section.md
@@ -23,9 +23,4 @@ machine: QEMU running (pid 8841)
 After building/downloading all required dependencies, this will perform
 a build that starts a QEMU/KVM virtual machine containing a NixOS
 system. The virtual machine mounts the Nix store of the host; this makes
-VM creation very fast, as no disk image needs to be created. Afterwards,
-you can view a pretty-printed log of the test:
-
-```ShellSession
-$ firefox result/log.html
-```
+VM creation very fast, as no disk image needs to be created.
diff --git a/nixos/doc/manual/from_md/development/running-nixos-tests.section.xml b/nixos/doc/manual/from_md/development/running-nixos-tests.section.xml
index 7159b95b22b0..77e08b0f1be6 100644
--- a/nixos/doc/manual/from_md/development/running-nixos-tests.section.xml
+++ b/nixos/doc/manual/from_md/development/running-nixos-tests.section.xml
@@ -26,9 +26,6 @@ machine: QEMU running (pid 8841)
     perform a build that starts a QEMU/KVM virtual machine containing a
     NixOS system. The virtual machine mounts the Nix store of the host;
     this makes VM creation very fast, as no disk image needs to be
-    created. Afterwards, you can view a pretty-printed log of the test:
+    created.
   </para>
-  <programlisting>
-$ firefox result/log.html
-</programlisting>
 </section>
