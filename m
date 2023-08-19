From: "traxys" <quentin+dev@familleboyer.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] vimPlugins.sg-nvim: update cargoHash
Date: Sat, 19 Aug 2023 18:42:06 +0000
Message-ID: <250233.patch.305b0eb2d166@nixpkgs.nixlore.dev>
In-Reply-To: <250233@nixpkgs.nixlore.dev>
References: <250233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250233/commits/305b0eb2d16600fb0b06bdc0d3210e43f40f0902
X-GitHub-Login: traxys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/overrides.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 010476b35491..68d1648bc73b 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -966,7 +966,7 @@ self: super: {
         pname = "sg-nvim-rust";
         inherit (old) version src;
 
-        cargoHash = "sha256-cMMNur6QKp87Q28JyCH2IMLE3xDVd7Irg9HvJ2AsnZc=";
+        cargoHash = "sha256-f14cGAGZFs4DG8FBKYDz1NY38TOuENW9Co2fywGc74E=";
 
         nativeBuildInputs = [ pkg-config ];
 
