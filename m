From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gummi: 0.8.1 -> 0.8.2
Date: Wed, 26 May 2021 10:01:50 +0000
Message-ID: <124462.c848640292@nixpkgs.nixlore.dev>
In-Reply-To: <124462@nixpkgs.nixlore.dev>
References: <124462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124462#issuecomment-848640292
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124462` at ebe3aaa7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- gummi

  1 suggestion:

- warning: unused-argument

Unused argument: `gnome`.
Near pkgs/applications/misc/gummi/default.nix:2:9:
```
  |
2 | , glib, gnome, gtk3, gtksourceview3, gtkspell3, poppler, texlive
  |         ^
```
