From: "arcadio" <arcadio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: StumpWM is outdated and broken
Date: Thu, 29 Dec 2022 06:25:41 +0000
Message-ID: <208198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208198
X-GitHub-Login: arcadio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of issue

StumpWM is currently broken and fails to build on nixos-22.11 and nixos-unstable, which affects `services.xserver.windowManager.stumpwm`. #203659 mentions StumpWM, but does not refer to its current broken state.

Updating the generated package at `pkgs/development/lisp-modules/quicklisp-to-nix-output/stumpwm.nix`, which is outdated, would solve the issue. Alternatively, it might be desirable to use `lisp-modules-new` by @Uthar?

###### Checklist

- [X] Checked the [nixpkgs master branch](https://github.com/NixOS/nixpkgs)
- [X] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

`nix search` name: `lispPackages.stumpwm`

current version: 20211209-git
desired version: 20221106-git

maintainers: @sternenseemann

###### Note for maintainers

Please tag this issue in your PR.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/208198
