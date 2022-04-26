From: "Julio Tain Sueiras" <juliosueiras@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] Change tabs to space for SetupDotnet.sh
Date: Tue, 26 Apr 2022 16:27:52 +0000
Message-ID: <170443.patch.69df4c3360d9@nixpkgs.nixlore.dev>
In-Reply-To: <170443@nixpkgs.nixlore.dev>
References: <170443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170443/commits/69df4c3360d9c49940ff754b32f2d46ca6980d06
X-GitHub-Login: juliosueiras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/ue5/SetupDotnet.sh | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/games/ue5/SetupDotnet.sh b/pkgs/games/ue5/SetupDotnet.sh
index d9b85947ffe1..141e83fae94d 100755
--- a/pkgs/games/ue5/SetupDotnet.sh
+++ b/pkgs/games/ue5/SetupDotnet.sh
@@ -8,18 +8,18 @@ IS_DOTNET_INSTALLED=0
 DOTNET_VERSION_PATH=$(command -v dotnet) || true
 
 if [ "$UE_USE_SYSTEM_DOTNET" == "1" ] && [ ! $DOTNET_VERSION_PATH == "" ] && [ -f $DOTNET_VERSION_PATH ]; then
-    IS_DOTNET_INSTALLED=1
+  IS_DOTNET_INSTALLED=1
 fi
 
 # Setup bundled Dotnet if cannot use installed one
 if [ $IS_DOTNET_INSTALLED -eq 0 ]; then
-	echo Setting up bundled DotNet SDK
-    CUR_DIR=`pwd`
-	export UE_DOTNET_DIR=$CUR_DIR/../../../Binaries/ThirdParty/DotNet/Linux
-	export PATH=$UE_DOTNET_DIR:$PATH
-    export DOTNET_ROOT=$UE_DOTNET_DIR
+  echo Setting up bundled DotNet SDK
+CUR_DIR=`pwd`
+  export UE_DOTNET_DIR=$CUR_DIR/../../../Binaries/ThirdParty/DotNet/Linux
+  export PATH=$UE_DOTNET_DIR:$PATH
+  export DOTNET_ROOT=$UE_DOTNET_DIR
 else
-	export IS_DOTNET_INSTALLED=$IS_DOTNET_INSTALLED
+  export IS_DOTNET_INSTALLED=$IS_DOTNET_INSTALLED
 fi
 
 cd "$START_DIR"
