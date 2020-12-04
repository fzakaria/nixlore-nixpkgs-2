From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/tools/networking/openssh/copyid.nix
Date: Fri, 04 Dec 2020 17:35:30 +0000
Message-ID: <105896.patch.ba1c387b373f@nixpkgs.nixlore.dev>
In-Reply-To: <105896@nixpkgs.nixlore.dev>
References: <105896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105896/commits/ba1c387b373fa46b98a5b08fe6c70cfab80feb56
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/openssh/copyid.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/openssh/copyid.nix b/pkgs/tools/networking/openssh/copyid.nix
index 3b3a0ba07d5e..403a0d18d723 100644
--- a/pkgs/tools/networking/openssh/copyid.nix
+++ b/pkgs/tools/networking/openssh/copyid.nix
@@ -8,5 +8,5 @@ runCommandNoCC "ssh-copy-id-${openssh.version}" {
   };
 } ''
   install -Dm 755 {${openssh},$out}/bin/ssh-copy-id
-  installManPage ${openssh}/share/man/man1/ssh-copy-id.1.gz
+  install -Dm 644 {${openssh},$out}/share/man/man1/ssh-copy-id.1.gz
 ''
