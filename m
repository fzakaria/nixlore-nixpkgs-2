From: "ilian" <ilian@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] vimPlugins.vim-clap: Fix maple hash
Date: Sun, 14 Feb 2021 16:24:33 +0000
Message-ID: <113126.patch.2ce822a4330c@nixpkgs.nixlore.dev>
In-Reply-To: <113126@nixpkgs.nixlore.dev>
References: <113126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113126/commits/2ce822a4330c23fe5a827e0a9a27c7a32bc9109a
X-GitHub-Login: ilian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/overrides.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
index 9b1aa6cd0510..416e52cacfba 100644
--- a/pkgs/misc/vim-plugins/overrides.nix
+++ b/pkgs/misc/vim-plugins/overrides.nix
@@ -731,7 +731,7 @@ self: super: {
             libiconv
           ];
 
-          cargoSha256 = "mq5q+cIWXDMeoZfumX1benulrP/AWKZnd8aI0OzY55c=";
+          cargoSha256 = "0r3ldipdfzhdivgc43bv31c1g9hl458yznabmfzxr2phpyvq2dnn";
         };
       in
       ''
