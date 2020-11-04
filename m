From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klog: init at 1.3.2
Date: Wed, 04 Nov 2020 00:37:55 +0000
Message-ID: <102669.c721448182@nixpkgs.nixlore.dev>
In-Reply-To: <102669@nixpkgs.nixlore.dev>
References: <102669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102669#issuecomment-721448182
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 102669` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- klog
```
configuring
QMAKEPATH=/nix/store/gnbsmzcp9n66vssz1sfv2yw26fd9xkb5-qtbase-5.15.0-dev:/nix/store/gnbsmzcp9n66vssz1sfv2yw26fd9xkb5-qtbase-5.15.0-dev:/nix/store/wacsr6pz13cvz7f6ih8v67yqj38sbvid-qtwayland-5.15.0-dev:/nix/store/wacsr6pz13cvz7f6ih8v67yqj38sbvid-qtwayland-5.15.0-dev:/nix/store/6vwwszsgsjnh794xfmbfacm5kk94ja2r-qtdeclarative-5.15.0-dev:/nix/store/6vwwszsgsjnh794xfmbfacm5kk94ja2r-qtdeclarative-5.15.0-dev:/nix/store/1rvchzwm3c96i1dikdx43h5d7krjhb1l-qtsvg-5.15.0-dev:/nix/store/1rvchzwm3c96i1dikdx43h5d7krjhb1l-qtsvg-5.15.0-dev:/nix/store/z4asv7pi13zwb5wif4ibirjp0i5xv4y4-qttools-5.15.0-dev:/nix/store/z4asv7pi13zwb5wif4ibirjp0i5xv4y4-qttools-5.15.0-dev:/nix/store/76j9qcdl6gl6bkcjqa1mn6b8ivdf9pd9-qtserialport-5.15.0-dev:/nix/store/76j9qcdl6gl6bkcjqa1mn6b8ivdf9pd9-qtserialport-5.15.0-dev:/nix/store/il1jq45yjkzmg1cgq3gcglybkdh32zh1-qtcharts-5.15.0-dev:/nix/store/il1jq45yjkzmg1cgq3gcglybkdh32zh1-qtcharts-5.15.0-dev
qmake PREFIX=/nix/store/7mhiy9a8hgi3accvwgd3h856ksin40mj-klog-1.3.2 NIX_OUTPUT_OUT=/nix/store/7mhiy9a8hgi3accvwgd3h856ksin40mj-klog-1.3.2 NIX_OUTPUT_DEV=/nix/store/7mhiy9a8hgi3accvwgd3h856ksin40mj-klog-1.3.2 NIX_OUTPUT_BIN=/nix/store/7mhiy9a8hgi3accvwgd3h856ksin40mj-klog-1.3.2 NIX_OUTPUT_DOC=/nix/store/7mhiy9a8hgi3accvwgd3h856ksin40mj-klog-1.3.2/share/doc/qt-5.15.0 NIX_OUTPUT_QML=/nix/store/7mhiy9a8hgi3accvwgd3h856ksin40mj-klog-1.3.2/lib/qt-5.15.0/qml NIX_OUTPUT_PLUGIN=/nix/store/7mhiy9a8hgi3accvwgd3h856ksin40mj-klog-1.3.2/lib/qt-5.15.0/plugins KLog.pro QMAKE_LRELEASE=/nix/store/z4asv7pi13zwb5wif4ibirjp0i5xv4y4-qttools-5.15.0-dev/bin/lrelease
Project ERROR: Cannot run compiler 'g++'. Output:
===================
===================
Maybe you forgot to setup the environment?
```
