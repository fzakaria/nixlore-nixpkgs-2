From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exa: remove as unmaintained upstream
Date: Mon, 11 Sep 2023 15:12:06 +0000
Message-ID: <253683.c1714088899@nixpkgs.nixlore.dev>
In-Reply-To: <253683@nixpkgs.nixlore.dev>
References: <253683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253683#issuecomment-1714088899
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> maintained by a different group of people.

For the record, Mélanie Chauvel maintained `exa` for years and has been active in `exa` since 2018, and she is also a maintainer on `eza`.

I was made aware that [Archlinux Extra](https://archlinux.org/packages/extra/x86_64/eza/) does have [symlink](https://gitlab.archlinux.org/archlinux/packaging/packages/eza/-/blob/main/PKGBUILD#L44) from `exa` to `eza`. There is also a noticeable amount of users that have asked for this.

That said, I personally prefer users making this a conscious choice.

But we might provide some feature flag that creates a symlink or something like it, and I'll make sure to add it to `eza` in [nixpkgs](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/tools/misc/eza/default.nix#L49) on the following release as a `lib.optional`, in the same way we currently do `gitSupport`. That *should* make most people happy. (@peterhoeg)?
