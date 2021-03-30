From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt5.qtwebengine: 5.15.2 -> 5.15.3
Date: Tue, 30 Mar 2021 10:08:38 +0000
Message-ID: <116724.c810095155@nixpkgs.nixlore.dev>
In-Reply-To: <116724@nixpkgs.nixlore.dev>
References: <116724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116724#issuecomment-810095155
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke QtWebChannel:
```
CMake Error at /nix/store/bfv70pjhrmpbxmavm7x20wzrdari48mw-qtwebengine-5.15.3-a059e74-dev/lib/cmake/Qt5WebEngineCore/Qt5WebEngineCoreConfig.cmake:97 (find_package):
  Could not find a configuration file for package "Qt5WebChannel" that is
  compatible with requested version "5.15.3".

  The following configuration files were considered but not accepted:

    /nix/store/i33h0wqanlbvjpcfianvvf72v1l94407-qtwebchannel-5.15.2-dev/lib/cmake/Qt5WebChannel/Qt5WebChannelConfig.cmake, version: 5.15.2
```
At least that's the error I get in #115368.
