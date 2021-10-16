From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] qt6.qtModule: fatal error is only warning TODO rebase fixup a67bd4f
Date: Sat, 16 Oct 2021 14:45:14 +0000
Message-ID: <141883.patch.74e7caf448c8@nixpkgs.nixlore.dev>
In-Reply-To: <141883@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883/commits/74e7caf448c8c1df1aef35e864f4bd7a88a35cb1
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-6/qtModule.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/qt-6/qtModule.nix b/pkgs/development/libraries/qt-6/qtModule.nix
index b40bb10ddc5c..b67965098351 100644
--- a/pkgs/development/libraries/qt-6/qtModule.nix
+++ b/pkgs/development/libraries/qt-6/qtModule.nix
@@ -128,7 +128,7 @@ mkDerivation (args // {
       mkdir -p $bin/lib/qt-${self.qtbase.version}
       mv $out/plugins $bin/lib/qt-${self.qtbase.version}
     elif [ -n "$bin" ]; then
-      echo 'fatal error: qt module has no plugins but "bin" output'
+      echo 'FIXME warning: qt module has no plugins but "bin" output'
       echo 'todo: in qtModule for ${pname}-${version}, remove:'
       echo '  outputs = [ "out" "dev" "bin" ];'
     fi
