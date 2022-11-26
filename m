From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] qt6: add darwin support
Date: Sat, 26 Nov 2022 20:20:06 +0000
Message-ID: <202015.c1328107824@nixpkgs.nixlore.dev>
In-Reply-To: <202015@nixpkgs.nixlore.dev>
References: <202015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202015#issuecomment-1328107824
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only `nixpkgs-review` failure on macos 10.15 is `qt6Packages.qtpbfimageplugin`

```
error: builder for '/nix/store/parr73p18fqlvlh1pb11xdpakhm19nmv-qtpbfimageplugin-2.3.drv' failed with exit code 3;
       last 10 log lines:
       > qmakePrePhase
       > qtPreHook
       > unpacking sources
       > unpacking source archive /nix/store/5mlr3h6h5wg5bv538p0zfhxgamwjmazs-source
       > source root is source
       > patching sources
       > configuring
       > QMAKEPATH=/nix/store/4rx1h4vidblyqk2mnzga2j0rml2dqg42-qtbase-6.4.1-dev
       > qmake PREFIX=/nix/store/96xyjdmf92wc29klaqhqyzgrxbsjaw6z-qtpbfimageplugin-2.3 NIX_OUTPUT_OUT=/nix/store/96xyjdmf92wc29klaqhqyzgrxbsjaw6z-qtpbfimageplugin-2.3 NIX_OUTPUT_DEV=/nix/store/96xyjdmf92wc29klaqhqyzgrxbsjaw6z-qtpbfimageplugin-2.3 NIX_OUTPUT_BIN=/nix/store/96xyjdmf92wc29klaqhqyzgrxbsjaw6z-qtpbfimageplugin-2.3 NIX_OUTPUT_QML=/nix/store/96xyjdmf92wc29klaqhqyzgrxbsjaw6z-qtpbfimageplugin-2.3/lib/qt-6/qml NIX_OUTPUT_PLUGIN=/nix/store/96xyjdmf92wc29klaqhqyzgrxbsjaw6z-qtpbfimageplugin-2.3/lib/qt-6/plugins CONFIG+=release CONFIG+=c++17 QMAKE_MACOSX_DEPLOYMENT_TARGET=10.15
       > Project ERROR: Could not resolve SDK Path for 'macosx' using --show-sdk-path
```
