From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libndp: 1.7 -> 1.8
Date: Sun, 23 May 2021 05:00:24 +0000
Message-ID: <124097.c846502362@nixpkgs.nixlore.dev>
In-Reply-To: <124097@nixpkgs.nixlore.dev>
References: <124097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124097#issuecomment-846502362
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124097` at e9d9dfc3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  58 packages marked as broken and skipped:

- gimpPlugins.exposureBlend
- gimpPlugins.texturize
- glimpsePlugins.exposureBlend
- glimpsePlugins.texturize
- gnome.gnome-documents
- googleearth-pro
- libsForQt512.alkimia
- libsForQt512.discover
- libsForQt512.kde-cli-tools
- libsForQt512.kdelibs4support
- ...

  401 packages skipped due to time constraints:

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

  1 package built successfully:

- libndp

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/libndp/default.nix:15:5:
```
   |
15 |     maintainers = [ ];
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/libndp/default.nix:16:5:
```
   |
16 |     license = licenses.lgpl21;
   |     ^
```
