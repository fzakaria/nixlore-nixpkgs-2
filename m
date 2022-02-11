From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/17] various packages: remove gconf dependency
Date: Fri, 11 Feb 2022 14:27:01 +0000
Message-ID: <159252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159252
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Part of #39976. Electron-based applications no longer require gconf: https://github.com/electron/electron/issues/2727 https://github.com/electron/electron/pull/19498

###### Things done
Checked that each program still launches successfully.
- Built on platform(s)
  - [x] x86_64-linux
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

nixpkgs-review:
```
27 packages built:
betaflight-configurator brave chromedriver cypress emuflight-configurator ferdi franz gitter google-chrome google-chrome-beta google-chrome-dev icecat-bin inav-configurator insomnia mongodb-compass mullvad-vpn nwjs nwjs-sdk onlykey opera selendroid selenium-server-standalone signal-desktop skypeforlinux slack unityhub vivaldi
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/159252
base-commit: 6321c75b5f90602133f7d84d997e433b69f410b1
