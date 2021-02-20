From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-applet-virtual-desktop-bar: init at unstable-2021-02-20
Date: Sat, 20 Feb 2021 14:41:03 +0000
Message-ID: <113786.c782691828@nixpkgs.nixlore.dev>
In-Reply-To: <113786@nixpkgs.nixlore.dev>
References: <113786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113786#issuecomment-782691828
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113786` at 905c777d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- libsForQt512.plasma-applet-virtual-desktop-bar <https://gist.github.com/fa4a3dc80e08b015a16eaa0962c78744>

  2 packages built:

- libsForQt5.plasma-applet-virtual-desktop-bar <https://gist.github.com/cf23cc3293f343292343802969954904> (libsForQt515.plasma-applet-virtual-desktop-bar ,plasma5Packages.plasma-applet-virtual-desktop-bar)
- libsForQt514.plasma-applet-virtual-desktop-bar <https://gist.github.com/d4daa994d721d16c602c140f6007bcc7>

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/desktops/plasma-5/3rdparty/addons/virtual-desktop-bar.nix:32:5:
```
   |
32 |     maintainers = with maintainers; [ ];
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/desktops/plasma-5/3rdparty/addons/virtual-desktop-bar.nix:30:5:
```
   |
30 |     license = licenses.gpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 113786` at 905c777d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- libsForQt512.plasma-applet-virtual-desktop-bar <https://gist.github.com/d1dba01558619e0438afd221b6382129>

  2 packages built:

- libsForQt5.plasma-applet-virtual-desktop-bar <https://gist.github.com/b9b9a835e437c3e5d733958f5641b0ab> (libsForQt515.plasma-applet-virtual-desktop-bar ,plasma5Packages.plasma-applet-virtual-desktop-bar)
- libsForQt514.plasma-applet-virtual-desktop-bar <https://gist.github.com/68bb21ede0bc4d7564a19c66df165314>

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/desktops/plasma-5/3rdparty/addons/virtual-desktop-bar.nix:32:5:
```
   |
32 |     maintainers = with maintainers; [ ];
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/desktops/plasma-5/3rdparty/addons/virtual-desktop-bar.nix:30:5:
```
   |
30 |     license = licenses.gpl3;
   |     ^
```
