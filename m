From: "Yuriy Taraday" <yuriy.taraday@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nodejs: Add 16.20.1 to permittedInsecurePackages in release.nix
Date: Fri, 23 Jun 2023 15:32:59 +0000
Message-ID: <239400.patch.81389b214017@nixpkgs.nixlore.dev>
In-Reply-To: <239400@nixpkgs.nixlore.dev>
References: <239400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239400/commits/81389b214017993beb1a13039b1cd91968d4a624
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nodejs package has been updated in https://github.com/NixOS/nixpkgs/pull/238884
but it wasn't added here, so Hydra doesn't build any packages depending
on it.
---
 pkgs/top-level/release.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index e371f50bda31..59208a9d22ff 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -26,7 +26,7 @@
         # and it will be too much painful for our users to recompile them
         # for no real reason.
         # Remove them for 23.11.
-        "nodejs-16.20.0"
+        "nodejs-16.20.1"
         "openssl-1.1.1u"
       ];
     };
