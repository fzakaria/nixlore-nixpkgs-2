From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_3.38_=E2=86=92_40?=
Date: Tue, 13 Apr 2021 20:52:09 +0000
Message-ID: <117081.c819046921@nixpkgs.nixlore.dev>
In-Reply-To: <117081@nixpkgs.nixlore.dev>
References: <117081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117081#issuecomment-819046921
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libhandy no longer depends on webkitgtk through glade.

Confirmed it works using `env GLADE_CATALOG_SEARCH_PATH=$(nix-build -A libhandy.glade --no-out-link)/share/glade/catalogs GLADE_MODULE_SEARCH_PATH=$(nix-build -A libhandy.glade --no-out-link)/lib/glade/modules $(nix-build -A glade --no-out-link)/bin/glade`.
