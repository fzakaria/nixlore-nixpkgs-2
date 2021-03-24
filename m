From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libaom: 2.0.2 -> 3.0.0
Date: Wed, 24 Mar 2021 13:59:50 +0000
Message-ID: <117466.c805845729@nixpkgs.nixlore.dev>
In-Reply-To: <117466@nixpkgs.nixlore.dev>
References: <117466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117466#issuecomment-805845729
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117466` at 5ad0f55e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  24 packages marked as broken and skipped:

- autotrace
- gimpPlugins.exposureBlend
- gimpPlugins.texturize
- glimpsePlugins.exposureBlend
- glimpsePlugins.texturize
- gnome3.gnome-books
- gnome3.gnome-documents
- gnunet-gtk
- hhvm
- invoice2data
- ...

  557 packages skipped due to time constraints:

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

  2 packages built successfully:

- libaom
- libavif

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/libraries/libaom/default.nix:13:15:
```
   |
13 |   patches = [ ./outputs.patch ];
   |               ^
```
