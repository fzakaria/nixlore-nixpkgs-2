From: =?utf-8?q?Adrian_Lucr=C3=A8ce_C=C3=A9leste?= <adrian.lucrece.celeste@ibm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Correct the has for x86_64 linux
Date: Thu, 24 Nov 2022 20:27:15 +0000
Message-ID: <202733.patch.e6ba43d989c4@nixpkgs.nixlore.dev>
In-Reply-To: <202733@nixpkgs.nixlore.dev>
References: <202733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202733/commits/e6ba43d989c40074ff6e4ca9ae5d80088eccb266
X-GitHub-Login: AdrianKoshka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/powershell/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/shells/powershell/default.nix b/pkgs/shells/powershell/default.nix
index af84ac9ab6d2..21cecbca473b 100644
--- a/pkgs/shells/powershell/default.nix
+++ b/pkgs/shells/powershell/default.nix
@@ -7,7 +7,7 @@ let archString = if stdenv.isAarch64 then "arm64"
     platformString = if stdenv.isDarwin then "osx"
                      else if stdenv.isLinux then "linux"
                      else throw "unsupported platform";
-    platformSha = if (stdenv.isDarwin && stdenv.isx86_64) then "sha256-GCU1z5zM6hmq8fPqLszzQJ1x0vsA8kJUaLTSGb6YJTw="
+    platformSha = if (stdenv.isDarwin && stdenv.isx86_64) then "sha256-Nt8dDGFMryt578FyWgGlqk8vv1rJfBH7c5Bx2Rk3Xp4="
                      else if (stdenv.isDarwin && stdenv.isAarch64) then "sha256-Fvqf6ePX1uE7cHWRekBo/1IFUFSXI/mUWptUZnzKEoM="
                      else if (stdenv.isLinux && stdenv.isx86_64) then "sha256-Gu8sYzFv/IYZCQk0zlzD+URyWmaz4qjpbPbtvOycsuA="
                      else if (stdenv.isLinux && stdenv.isAarch64) then "sha256-yuUO7ZiurZJ/xksF/hThRL/SnbRubI5KEVPZDH5BRBU="
