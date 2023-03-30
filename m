From: "Josh van Leeuwen" <me@joshvanl.dev>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_Add_=E2=80=98proxyVendor=3Dtrue=E2=80=99?=
Date: Thu, 30 Mar 2023 17:21:35 +0000
Message-ID: <223934.patch.c6a04a00a669@nixpkgs.nixlore.dev>
In-Reply-To: <223934@nixpkgs.nixlore.dev>
References: <223934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223934/commits/c6a04a00a6690d87b4df3aa32b38420a68ecd1be
X-GitHub-Login: JoshVanL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves vendor hash mismatch across operating systems.

Signed-off-by: joshvanl <me@joshvanl.dev>
---
 pkgs/development/tools/dapr/cli/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/dapr/cli/default.nix b/pkgs/development/tools/dapr/cli/default.nix
index f670ff10e577..8577198d4757 100644
--- a/pkgs/development/tools/dapr/cli/default.nix
+++ b/pkgs/development/tools/dapr/cli/default.nix
@@ -11,7 +11,9 @@ buildGoModule rec {
     sha256 = "sha256-LBsJjAtsKlecRhes9q+HYCwlhZn0jUhhEzu62nATGz8=";
   };
 
-  vendorSha256 = "sha256-8xRU/CJMP39U/sXug17ck5cHPz5ujFU/XKpGnEq93tg=";
+  vendorSha256 = "sha256-t2uew44kLLDM6cuWUV5Joa+h88BhRv3GnnckDshB5Tw=";
+
+  proxyVendor = true;
 
   nativeBuildInputs = [ installShellFiles ];
 
