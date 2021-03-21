From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mobile-broadband-provider-info: fix build
Date: Sun, 21 Mar 2021 14:34:04 +0000
Message-ID: <117122.c803592868@nixpkgs.nixlore.dev>
In-Reply-To: <117122@nixpkgs.nixlore.dev>
References: <117122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117122#issuecomment-803592868
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117122` at 4e459e1c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  127 packages marked as broken and skipped:

- gimpPlugins.exposureBlend
- gimpPlugins.texturize
- glimpsePlugins.exposureBlend
- glimpsePlugins.texturize
- gnome3.gnome-books
- gnome3.gnome-documents
- gnunet-gtk
- libsForQt512.akonadi-calendar
- libsForQt512.akonadiconsole
- libsForQt512.alkimia
- ...

  531 packages skipped due to time constraints:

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

- mobile-broadband-provider-info <https://gist.github.com/e873bbd3d56853fcd8f9543bdec5af7d>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/data/misc/mobile-broadband-provider-info/default.nix:24:5:
```
   |
24 |     maintainers = [ ];
   |     ^
```
