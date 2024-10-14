From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt `mkDerivation` is slightly broken, redundant and should be deprecated
Date: Mon, 14 Oct 2024 07:11:44 +0000
Message-ID: <180841.c2410224615@nixpkgs.nixlore.dev>
In-Reply-To: <180841@nixpkgs.nixlore.dev>
References: <180841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180841#issuecomment-2410224615
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remaining usages, in checklist form (only 10 usages left in code, not including its definition):

- [x] [pkgs/tools/misc/r3ctl/default.nix](https://github.com/NixOS/nixpkgs/blob/a3c0b3b21515f74fd2665903d4ce6bc4dc81c77c/pkgs/tools/misc/r3ctl/default.nix#L10)
    - https://github.com/NixOS/nixpkgs/pull/348577
- [x] [pkgs/by-name/os/oscar/package.nix](https://github.com/NixOS/nixpkgs/blob/a3c0b3b21515f74fd2665903d4ce6bc4dc81c77c/pkgs/by-name/os/oscar/package.nix#L8)
    - https://github.com/NixOS/nixpkgs/pull/348577
- [x] [pkgs/applications/networking/synology-drive-client/default.nix](https://github.com/NixOS/nixpkgs/blob/a3c0b3b21515f74fd2665903d4ce6bc4dc81c77c/pkgs/applications/networking/synology-drive-client/default.nix#L28)
    - https://github.com/NixOS/nixpkgs/pull/348577
- [x] [pkgs/by-name/kg/kgeotag/package.nix](https://github.com/NixOS/nixpkgs/blob/a3c0b3b21515f74fd2665903d4ce6bc4dc81c77c/pkgs/by-name/kg/kgeotag/package.nix#L4)
    - https://github.com/NixOS/nixpkgs/pull/348577
- [x] [pkgs/applications/networking/synology-cloud-sync-decryption-tool/default.nix](https://github.com/NixOS/nixpkgs/blob/a3c0b3b21515f74fd2665903d4ce6bc4dc81c77c/pkgs/applications/networking/synology-cloud-sync-decryption-tool/default.nix#L4)
  - https://github.com/NixOS/nixpkgs/pull/427909
- [x] [pkgs/by-name/ne/neovim-qt/package.nix](https://github.com/NixOS/nixpkgs/blob/a3c0b3b21515f74fd2665903d4ce6bc4dc81c77c/pkgs/by-name/ne/neovim-qt/package.nix#L6)
    - https://github.com/NixOS/nixpkgs/pull/348577
- [x] [pkgs/applications/networking/remote/x2goclient/default.nix](https://github.com/NixOS/nixpkgs/blob/a3c0b3b21515f74fd2665903d4ce6bc4dc81c77c/pkgs/applications/networking/remote/x2goclient/default.nix#L18)
    - https://github.com/NixOS/nixpkgs/pull/348577
- [x] [pkgs/by-name/qd/qdirstat/package.nix](https://github.com/NixOS/nixpkgs/blob/a3c0b3b21515f74fd2665903d4ce6bc4dc81c77c/pkgs/by-name/qd/qdirstat/package.nix#L12)
    - https://github.com/NixOS/nixpkgs/pull/348577
- [x] [pkgs/applications/audio/soundwireserver/default.nix](https://github.com/NixOS/nixpkgs/blob/a3c0b3b21515f74fd2665903d4ce6bc4dc81c77c/pkgs/applications/audio/soundwireserver/default.nix#L9)
     - https://github.com/NixOS/nixpkgs/pull/348577
- [x] [pkgs/tools/security/pinentry/default.nix](https://github.com/NixOS/nixpkgs/blob/a3c0b3b21515f74fd2665903d4ce6bc4dc81c77c/pkgs/tools/security/pinentry/default.nix#L67)
    - https://github.com/NixOS/nixpkgs/pull/348468

Plus some outdated documentation that makes reference to it:

- [x] [doc/languages-frameworks/gnome.section.md](https://github.com/NixOS/nixpkgs/blob/a3c0b3b21515f74fd2665903d4ce6bc4dc81c77c/doc/languages-frameworks/gnome.section.md?plain=1#L160)
    - #348646

And, of course, the definition itself:
- [ ] [pkgs/development/libraries/qt-5/mkDerivation.nix](https://github.com/NixOS/nixpkgs/blob/0741d0e0cfaa9f3cf8cb1830e6fcff9e3803ff2c/pkgs/development/libraries/qt-5/mkDerivation.nix)
- [ ] [pkgs/development/libraries/qt-5/5.15/default.nix](https://github.com/NixOS/nixpkgs/blob/9cc103ef59199821daec845006af83b105ce9c37/pkgs/development/libraries/qt-5/5.15/default.nix#L243-L245)
