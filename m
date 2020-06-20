From: "Alberto Berti" <alberto@metapensiero.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 094/100] Fix acpi override load
Date: Sat, 20 Jun 2020 11:12:10 +0000
Message-ID: <91160.patch.9939e5b3a491@nixpkgs.nixlore.dev>
In-Reply-To: <91160@nixpkgs.nixlore.dev>
References: <91160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91160/commits/9939e5b3a491a230834794aad2d53c4f3e4365f1
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As proposed by @garbas in #60
---
 lenovo/thinkpad/x1/6th-gen/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lenovo/thinkpad/x1/6th-gen/default.nix b/lenovo/thinkpad/x1/6th-gen/default.nix
index 1be069a87e61..4a10a23156ab 100644
--- a/lenovo/thinkpad/x1/6th-gen/default.nix
+++ b/lenovo/thinkpad/x1/6th-gen/default.nix
@@ -27,6 +27,6 @@
   #   "mem_sleep_default=deep"
   # ];
   # boot.initrd.prepend = [
-  #   "/boot/acpi_override"
+  #   "${/boot/acpi_override}"
   # ];
 }
