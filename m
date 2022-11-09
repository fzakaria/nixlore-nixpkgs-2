From: =?utf-8?q?Tom_Houl=C3=A9?= <tom@tomhoule.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nodePackages.prisma: 4.5.0 -> 4.6.0
Date: Wed, 09 Nov 2022 11:09:48 +0000
Message-ID: <200367.patch.908885b5680c@nixpkgs.nixlore.dev>
In-Reply-To: <200367@nixpkgs.nixlore.dev>
References: <200367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200367/commits/908885b5680c2238cb51b6fcba989b65137f0fd7
X-GitHub-Login: tomhoule
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/node-packages/overrides.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/node-packages/overrides.nix b/pkgs/development/node-packages/overrides.nix
index 407879af045c..d08e0a70c0be 100644
--- a/pkgs/development/node-packages/overrides.nix
+++ b/pkgs/development/node-packages/overrides.nix
@@ -413,7 +413,7 @@ final: prev: {
 
     src = fetchurl {
       url = "https://registry.npmjs.org/prisma/-/prisma-${version}.tgz";
-      sha512 = "sha512-9Aeg4qiKlv9Wsjz4NO8k2CzRzlvS3A4FYVJ5+28sBBZ0eEwbiVOE/Jj7v6rZC1tFW2s4GSICQOAyuOjc6WsNew==";
+      sha512 = "sha512-TAnObUMGCM9NLt9nsRs1WWYQGPKsJOK8bN/7gSAnBcYIxMCFFDe+XtFYJbyTzsJZ/i+0rH4zg8au3m7HX354LA==";
     };
     postInstall = with pkgs; ''
       wrapProgram "$out/bin/prisma" \
