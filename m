From: "Wei Tang" <wei@that.world>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/step-ca: fix comment typo
Date: Tue, 26 Oct 2021 18:47:48 +0000
Message-ID: <143040.patch.7c7cd951c543@nixpkgs.nixlore.dev>
In-Reply-To: <143040@nixpkgs.nixlore.dev>
References: <143040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143040/commits/7c7cd951c543833cb09eb7cc59745bcd9f538b92
X-GitHub-Login: sorpaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/step-ca.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/step-ca.nix b/nixos/modules/services/security/step-ca.nix
index 2eccc30e4056..db7f81acd2a3 100644
--- a/nixos/modules/services/security/step-ca.nix
+++ b/nixos/modules/services/security/step-ca.nix
@@ -119,7 +119,7 @@ in
           ];
 
           # ProtectProc = "invisible"; # not supported by upstream yet
-          # ProcSubset = "pid"; # not supported by upstream upstream yet
+          # ProcSubset = "pid"; # not supported by upstream yet
           # PrivateUsers = true; # doesn't work with privileged ports therefore not supported by upstream
 
           DynamicUser = true;
