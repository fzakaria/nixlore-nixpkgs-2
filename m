From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mm-common: 1.0.2 -> 1.0.3
Date: Sun, 12 Sep 2021 09:00:12 +0000
Message-ID: <137487.r752135976@nixpkgs.nixlore.dev>
In-Reply-To: <137487@nixpkgs.nixlore.dev>
References: <137487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137487#pullrequestreview-752135976
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

[Changes](https://ftp.gnome.org/pub/GNOME/sources/mm-common/1.0/mm-common-1.0.3.news) look okay:

> mm-common 1.0.3 (2021-05-20)
>
> Meson build:
> * Make it possible to use mm-common as a subproject
>   (Kjell Ahlstedt)
> * extra-install-cmd.py: Ignore FileNotFoundError
>   (Kjell Ahlstedt)
> * Make quiet installations possible
>   (Kjell Ahlstedt)
>
> Skeletonmm:
> * Fix versioning on macOS
>   (Kjell Ahlstedt) Pull request sigc++!65 <https://gitlab.gnome.org/GNOME/mm-common/merge_requests/65> (Tom Schoonjans)
> * Use relative paths to untracked/
>   (Kjell Ahlstedt) Merge request gtkmm!61 (Mingli Yu)
> * Update dependencies in Meson build files:
>   glibmm-2.4 -> glibmm-2.68, sigc++-2.0 -> sigc++-3.0
>   (Kjell Ahlstedt)
> * Make it possible to use skeletonmm as a subproject
>   (Kjell Ahlstedt)
>

There are not really any dependencies (this is mostly a template). We should probably switch platforms to unix but :woman_shrugging:

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
