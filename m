From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imagemagick: 6.9.11-29 -> 6.9.11-57
Date: Sat, 23 Jan 2021 20:20:54 +0000
Message-ID: <109244.c766173541@nixpkgs.nixlore.dev>
In-Reply-To: <109244@nixpkgs.nixlore.dev>
References: <109244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109244#issuecomment-766173541
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 109244` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- imagemagick

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

imagemagick:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern '/nix/store/8d70a1dc03f1j4lvddf66faahnrg4bzy-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/mcxksaa14i9m2d16z80dp87b4mz10nrg-imagemagick-6.9.11-57-dev/bin/Magick++-config'
substituteStream(): WARNING: pattern '/nix/store/8d70a1dc03f1j4lvddf66faahnrg4bzy-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/mcxksaa14i9m2d16z80dp87b4mz10nrg-imagemagick-6.9.11-57-dev/bin/Magick++-config'
substituteStream(): WARNING: pattern '/nix/store/8d70a1dc03f1j4lvddf66faahnrg4bzy-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/mcxksaa14i9m2d16z80dp87b4mz10nrg-imagemagick-6.9.11-57-dev/bin/Magick-config'
substituteStream(): WARNING: pattern '/nix/store/8d70a1dc03f1j4lvddf66faahnrg4bzy-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/mcxksaa14i9m2d16z80dp87b4mz10nrg-imagemagick-6.9.11-57-dev/bin/Magick-config'
substituteStream(): WARNING: pattern '/nix/store/8d70a1dc03f1j4lvddf66faahnrg4bzy-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/mcxksaa14i9m2d16z80dp87b4mz10nrg-imagemagick-6.9.11-57-dev/bin/MagickCore-config'
substituteStream(): WARNING: pattern '/nix/store/8d70a1dc03f1j4lvddf66faahnrg4bzy-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/mcxksaa14i9m2d16z80dp87b4mz10nrg-imagemagick-6.9.11-57-dev/bin/MagickCore-config'
substituteStream(): WARNING: pattern '/nix/store/8d70a1dc03f1j4lvddf66faahnrg4bzy-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/mcxksaa14i9m2d16z80dp87b4mz10nrg-imagemagick-6.9.11-57-dev/bin/MagickWand-config'
substituteStream(): WARNING: pattern '/nix/store/8d70a1dc03f1j4lvddf66faahnrg4bzy-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/mcxksaa14i9m2d16z80dp87b4mz10nrg-imagemagick-6.9.11-57-dev/bin/MagickWand-config'
substituteStream(): WARNING: pattern '/nix/store/8d70a1dc03f1j4lvddf66faahnrg4bzy-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/mcxksaa14i9m2d16z80dp87b4mz10nrg-imagemagick-6.9.11-57-dev/bin/Wand-config'
substituteStream(): WARNING: pattern '/nix/store/8d70a1dc03f1j4lvddf66faahnrg4bzy-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/mcxksaa14i9m2d16z80dp87b4mz10nrg-imagemagick-6.9.11-57-dev/bin/Wand-config'
```
Please check the offending substituteInPlace for typos or changes in source.
