From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add a few KDE applications
Date: Fri, 07 May 2021 16:43:39 +0000
Message-ID: <122040.c834611521@nixpkgs.nixlore.dev>
In-Reply-To: <122040@nixpkgs.nixlore.dev>
References: <122040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122040#issuecomment-834611521
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122040` at f7291299 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- libsForQt512.akonadi-calendar-tools
- libsForQt512.kaccounts-providers
- libsForQt512.kio-gdrive
- libsForQt514.akonadi-calendar-tools

  5 packages built successfully:

- libsForQt5.akonadi-calendar-tools (libsForQt515.akonadi-calendar-tools ,plasma5Packages.akonadi-calendar-tools)
- libsForQt5.kaccounts-providers (libsForQt515.kaccounts-providers ,plasma5Packages.kaccounts-providers)
- libsForQt5.kio-gdrive (libsForQt515.kio-gdrive ,plasma5Packages.kio-gdrive)
- libsForQt514.kaccounts-providers
- libsForQt514.kio-gdrive

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/akonadi-calendar-tools.nix:14:5:
```
   |
14 |     license = with lib.licenses; [ gpl2 lgpl21 ];
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/akonadi-calendar-tools.nix:14:5:
```
   |
14 |     license = with lib.licenses; [ gpl2 lgpl21 ];
   |     ^
```
--------

Result of `nixpkgs-review pr 122040` at 490ed2ca run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- libsForQt512.akonadi-calendar-tools
- libsForQt512.kaccounts-providers
- libsForQt512.kio-gdrive
- libsForQt514.akonadi-calendar-tools

  5 packages built successfully:

- libsForQt5.akonadi-calendar-tools (libsForQt515.akonadi-calendar-tools ,plasma5Packages.akonadi-calendar-tools)
- libsForQt5.kaccounts-providers (libsForQt515.kaccounts-providers ,plasma5Packages.kaccounts-providers)
- libsForQt5.kio-gdrive (libsForQt515.kio-gdrive ,plasma5Packages.kio-gdrive)
- libsForQt514.kaccounts-providers
- libsForQt514.kio-gdrive

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/akonadi-calendar-tools.nix:14:5:
```
   |
14 |     license = with lib.licenses; [ gpl2 cc0 ];
   |     ^
```
