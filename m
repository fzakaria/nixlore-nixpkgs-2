From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnunet: 0.14.0 -> 0.14.1; gnunet-gtk 0.13.1 -> 0.14.0
Date: Sat, 06 Mar 2021 12:09:56 +0000
Message-ID: <110606.c791925916@nixpkgs.nixlore.dev>
In-Reply-To: <110606@nixpkgs.nixlore.dev>
References: <110606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110606#issuecomment-791925916
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 110606` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- gnunet-gtk
```
builder for '/nix/store/667363vfiydw8wnw4p6ny3q74wva26sh-gnunet-gtk-0.13.1.drv' failed with exit code 1; last 10 log lines:
  checking GLADE_LIBS... -L/nix/store/j4sgvd6fpcj0i0b54g9k745gg6i06pil-glade-3.38.2/lib -L/nix/store/nb9dx0v21kmp6xhhjqwsdd1gw11my7pq-gtk+3-3.24.24/lib -L/nix/store/1y7vdq6pdj73aqf63jh9ixblas8inklw-atk-2.36.0/lib -L/nix/store/bqgh27q7fhkavvn7jf7gmyy084n5xgy2-glib-2.66.4/lib -L/nix/store/pcqjic85gc9vs4k9vrl8sqskmz4av2pr-cairo-1.16.0/lib -L/nix/store/2hms6sdg0b05y4ag361yxhfm9cpiapk4-gdk-pixbuf-2.42.2/lib -L/nix/store/54j1pgrcxb9qb2xlqn1dlswqrixjbll0-pango-1.47.0/lib -L/nix/store/jj9q6laz6f3k2znqbssdyilp6zlqw0ry-harfbuzz-2.7.4/lib -lgladeui-2 -Wl,--export-dynamic -lgmodule-2.0 -pthread -lgtk-3 -lgdk-3 -lz -lpangocairo-1.0 -lpango-1.0 -lharfbuzz -latk-1.0 -lcairo-gobject -lcairo -lgdk_pixbuf-2.0 -lgio-2.0 -lgobject-2.0 -lglib-2.0
  checking for gnutls... --with-gnutls not specified
  checking gnutls/abstract.h usability... yes
  checking gnutls/abstract.h presence... yes
  checking for gnutls/abstract.h... yes
  checking for gnutls_pubkey_import in -lgnutls... yes
  checking for GNUnet core... /nix/store/aawda90f2iv5x0dxp3ag74i37bclwc80-gnunet-0.14.0
  checking for GNUnet util library in /nix/store/00nvvlmfbykdb63p8i22irga55yiqvxy-gnunet-gtk-0.13.1... checking for gnunet/gnunet_util_lib.h... no
  checking for gnunet/gnunet_conversation_service.h... no
  configure: error: gnunet-gtk requires GNUnet
cannot build derivation '/nix/store/3srcxs8cawxjxfdxsv54qhjnxgvbpsj6-env.drv': 1 dependencies couldn't be built
error: --- Error ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ nix
build of '/nix/store/3srcxs8cawxjxfdxsv54qhjnxgvbpsj6-env.drv' failed
```
