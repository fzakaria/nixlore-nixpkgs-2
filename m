From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 74/83] ntlm_theft: drop ignored doInstallCheck
Date: Sun, 13 Dec 2026 17:30:43 +0000
Message-ID: <601939.patch.f3091deba4f4@nixpkgs.nixlore.dev>
In-Reply-To: <601939@nixpkgs.nixlore.dev>
References: <601939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601939/commits/f3091deba4f44e433b18e8b148750bf263ad18b3
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I3ab2ef8b6092481ff4b0a3ec59ce2dec6a6a6964
---
 pkgs/by-name/nt/ntlm_theft/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/nt/ntlm_theft/package.nix b/pkgs/by-name/nt/ntlm_theft/package.nix
index 01cb12388f02..067c1f372e0b 100644
--- a/pkgs/by-name/nt/ntlm_theft/package.nix
+++ b/pkgs/by-name/nt/ntlm_theft/package.nix
@@ -33,7 +33,6 @@ python3Packages.buildPythonApplication {
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   preVersionCheck = "export version=0.1.0";
-  doInstallCheck = true;
 
   passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
 
