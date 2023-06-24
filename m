From: "apfelkuchen06" <apfelkuchen@hrnz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] licenses: add opubl
Date: Sat, 24 Jun 2023 07:53:21 +0000
Message-ID: <239528.patch.a096e8d8f6cc@nixpkgs.nixlore.dev>
In-Reply-To: <239528@nixpkgs.nixlore.dev>
References: <239528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239528/commits/a096e8d8f6cc6ea7ac1032e83af955b7fb276ced
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index c7e5b14a37c0..d192d9a45403 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -873,6 +873,11 @@ in mkLicense lset) ({
     fullName = "OpenSSL License";
   };
 
+  opubl = {
+    spdxId = "OPUBL-1.0";
+    fullName = "Open Publication License v1.0";
+  };
+
   osl2 = {
     spdxId = "OSL-2.0";
     fullName = "Open Software License 2.0";
