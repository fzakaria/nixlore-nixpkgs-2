From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] visidata: replace pname with _visidata
Date: Thu, 30 Mar 2023 09:38:40 +0000
Message-ID: <223894.patch.33038e45421e@nixpkgs.nixlore.dev>
In-Reply-To: <223894@nixpkgs.nixlore.dev>
References: <223894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223894/commits/33038e45421efd3a0c8668449f79a80fc45ad938
X-GitHub-Login: Freed-Wu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/visidata/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/visidata/default.nix b/pkgs/applications/misc/visidata/default.nix
index 48b2a95ae672..7eaef8b202e7 100644
--- a/pkgs/applications/misc/visidata/default.nix
+++ b/pkgs/applications/misc/visidata/default.nix
@@ -132,7 +132,7 @@ buildPythonApplication rec {
   '';
   postInstall = ''
     python dev/zsh-completion.py
-    install -Dm644 _${pname} -t $out/share/zsh/site-functions
+    install -Dm644 _visidata -t $out/share/zsh/site-functions
   '';
 
   pythonImportsCheck = ["visidata"];
