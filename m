From: "arximboldi" <arximboldi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `qt5.qtwebengine` is marked broken on `x86_64-darwin`, however maybe it can be made work?
Date: Thu, 28 Jul 2022 16:17:39 +0000
Message-ID: <183383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183383
X-GitHub-Login: arximboldi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`qtwebengine` is marked broken on macOS x86 for a while: https://github.com/NixOS/nixpkgs/blob/9478ec747c459cf96a46f2ae4148cc3451df65c5/pkgs/development/libraries/qt-5/modules/qtwebengine.nix#L261-L265

Apparently it is because of the `apple_sdk` version, however, it seems this issue is maybe partly resolved: https://github.com/NixOS/nixpkgs/pull/176661

Can we make this work now?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/183383
