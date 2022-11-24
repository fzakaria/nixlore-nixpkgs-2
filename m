From: =?utf-8?q?Adrian_Lucr=C3=A8ce_C=C3=A9leste?= <adrian.lucrece.celeste@ibm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update hashes for linux/macOS x86_64/arm64, as the get hashes script spit out incorrect hashes?
Date: Thu, 24 Nov 2022 20:27:14 +0000
Message-ID: <202733.patch.f53a03f8ed50@nixpkgs.nixlore.dev>
In-Reply-To: <202733@nixpkgs.nixlore.dev>
References: <202733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202733/commits/f53a03f8ed50904a074dc77ffe56f26b5a92885c
X-GitHub-Login: AdrianKoshka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/powershell/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/shells/powershell/default.nix b/pkgs/shells/powershell/default.nix
index b181069f8f1b..af84ac9ab6d2 100644
--- a/pkgs/shells/powershell/default.nix
+++ b/pkgs/shells/powershell/default.nix
@@ -7,9 +7,9 @@ let archString = if stdenv.isAarch64 then "arm64"
     platformString = if stdenv.isDarwin then "osx"
                      else if stdenv.isLinux then "linux"
                      else throw "unsupported platform";
-    platformSha = if (stdenv.isDarwin && stdenv.isx86_64) then "sha256-U1c44JWhYZbnmQStp6DUDoiOiJ9t9Yd5wgH70p/3Grw="
-                     else if (stdenv.isDarwin && stdenv.isAarch64) then "sha256-N9dCP+D3/3lhD23zwXi97JBfSZ9GR8mtXgCR31otS8U="
-                     else if (stdenv.isLinux && stdenv.isx86_64) then "sha256-VEPnU/8TW7LysXIRDYO36F6kSPJ8haBZ0EO9SssNwkU="
+    platformSha = if (stdenv.isDarwin && stdenv.isx86_64) then "sha256-GCU1z5zM6hmq8fPqLszzQJ1x0vsA8kJUaLTSGb6YJTw="
+                     else if (stdenv.isDarwin && stdenv.isAarch64) then "sha256-Fvqf6ePX1uE7cHWRekBo/1IFUFSXI/mUWptUZnzKEoM="
+                     else if (stdenv.isLinux && stdenv.isx86_64) then "sha256-Gu8sYzFv/IYZCQk0zlzD+URyWmaz4qjpbPbtvOycsuA="
                      else if (stdenv.isLinux && stdenv.isAarch64) then "sha256-yuUO7ZiurZJ/xksF/hThRL/SnbRubI5KEVPZDH5BRBU="
                      else throw "unsupported platform";
     platformLdLibraryPath = if stdenv.isDarwin then "DYLD_FALLBACK_LIBRARY_PATH"
