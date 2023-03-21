From: "Robert Hensing" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] virtualbox: Edit description
Date: Tue, 21 Mar 2023 18:10:39 +0000
Message-ID: <222403.patch.c251abe9b45e@nixpkgs.nixlore.dev>
In-Reply-To: <222403@nixpkgs.nixlore.dev>
References: <222403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222403/commits/c251abe9b45ec5d7883472586d4ca8d54ed28fb0
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/virtualbox/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/virtualbox/default.nix b/pkgs/applications/virtualization/virtualbox/default.nix
index 84e45cf947e8..be48da55b923 100644
--- a/pkgs/applications/virtualization/virtualbox/default.nix
+++ b/pkgs/applications/virtualization/virtualbox/default.nix
@@ -230,7 +230,7 @@ in stdenv.mkDerivation {
   meta = {
     description = "PC emulator";
     longDescription = ''
-      VirtualBox is a powerful x86 and AMD64/Intel64 virtualization product for enterprise as well as home use.
+      VirtualBox is an x86 and AMD64/Intel64 virtualization product for enterprise and home use.
 
       To install on NixOS, please use the option `virtualisation.virtualbox.host.enable = true`.
       Please also check other options under `virtualisation.virtualbox`.
