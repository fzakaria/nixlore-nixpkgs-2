From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libaom: 3.0.0 -> 3.1.0
Date: Tue, 04 May 2021 13:10:17 +0000
Message-ID: <121685.c831929422@nixpkgs.nixlore.dev>
In-Reply-To: <121685@nixpkgs.nixlore.dev>
References: <121685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121685#issuecomment-831929422
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121685` at 8d56f162 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  26 packages marked as broken and skipped:

- autotrace
- gimpPlugins.exposureBlend
- gimpPlugins.texturize
- glimpsePlugins.exposureBlend
- glimpsePlugins.texturize
- gnome3.gnome-books
- gnome3.gnome-documents
- hhvm
- invoice2data
- libsForQt512.dragon
- ...

  570 packages skipped due to time constraints:

- MIDIVisualizer
- abiword
- adapta-gtk-theme
- almanah
- apostrophe
- aravis
- arc-theme
- areca
- arx-libertatis
- asc-key-to-qr-code-gif
- ...

  6 packages built successfully:

- dvdauthor
- imagemagick
- libaom
- libavif
- libheif
- libwmf

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/libraries/libaom/default.nix:13:15:
```
   |
13 |   patches = [ ./outputs.patch ];
   |               ^
```
