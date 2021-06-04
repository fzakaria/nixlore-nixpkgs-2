From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmbim: 1.24.6 -> 1.24.8
Date: Fri, 04 Jun 2021 14:36:59 +0000
Message-ID: <125675.c854777632@nixpkgs.nixlore.dev>
In-Reply-To: <125675@nixpkgs.nixlore.dev>
References: <125675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125675#issuecomment-854777632
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125675` at dff06674 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- googleearth-pro

  460 packages skipped due to time constraints:

- adapta-gtk-theme
- almanah
- apostrophe
- appgate-sdp
- arc-theme
- areca
- arx-libertatis
- asciidoc-full
- asciidoc-full-with-plugins
- astroid
- ...

  5 packages built successfully:

- libmbim
- libnma
- libqmi
- modemmanager
- networkmanager

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/libmbim/default.nix:41:3:
```
   |
41 |   meta = with lib; {
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/libmbim/default.nix:45:5:
```
   |
45 |     license = licenses.gpl2;
   |     ^
```
