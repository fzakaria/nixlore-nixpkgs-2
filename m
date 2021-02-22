From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick6: 6.9.11-60 -> 6.9.12-1
Date: Mon, 22 Feb 2021 17:58:39 +0000
Message-ID: <113998.c783558606@nixpkgs.nixlore.dev>
In-Reply-To: <113998@nixpkgs.nixlore.dev>
References: <113998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113998#issuecomment-783558606
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 113998` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- imagemagick

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

imagemagick:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern '/nix/store/vlggxvpr2zfv54q89fs429nqrhzlngb4-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/h61h6pc3k7fij2q7kh1fpg3sapn4lika-imagemagick-6.9.12-1-dev/bin/Magick++-config'
substituteStream(): WARNING: pattern '/nix/store/vlggxvpr2zfv54q89fs429nqrhzlngb4-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/h61h6pc3k7fij2q7kh1fpg3sapn4lika-imagemagick-6.9.12-1-dev/bin/Magick++-config'
substituteStream(): WARNING: pattern '/nix/store/vlggxvpr2zfv54q89fs429nqrhzlngb4-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/h61h6pc3k7fij2q7kh1fpg3sapn4lika-imagemagick-6.9.12-1-dev/bin/Magick-config'
substituteStream(): WARNING: pattern '/nix/store/vlggxvpr2zfv54q89fs429nqrhzlngb4-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/h61h6pc3k7fij2q7kh1fpg3sapn4lika-imagemagick-6.9.12-1-dev/bin/Magick-config'
substituteStream(): WARNING: pattern '/nix/store/vlggxvpr2zfv54q89fs429nqrhzlngb4-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/h61h6pc3k7fij2q7kh1fpg3sapn4lika-imagemagick-6.9.12-1-dev/bin/MagickCore-config'
substituteStream(): WARNING: pattern '/nix/store/vlggxvpr2zfv54q89fs429nqrhzlngb4-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/h61h6pc3k7fij2q7kh1fpg3sapn4lika-imagemagick-6.9.12-1-dev/bin/MagickCore-config'
substituteStream(): WARNING: pattern '/nix/store/vlggxvpr2zfv54q89fs429nqrhzlngb4-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/h61h6pc3k7fij2q7kh1fpg3sapn4lika-imagemagick-6.9.12-1-dev/bin/MagickWand-config'
substituteStream(): WARNING: pattern '/nix/store/vlggxvpr2zfv54q89fs429nqrhzlngb4-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/h61h6pc3k7fij2q7kh1fpg3sapn4lika-imagemagick-6.9.12-1-dev/bin/MagickWand-config'
substituteStream(): WARNING: pattern '/nix/store/vlggxvpr2zfv54q89fs429nqrhzlngb4-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/h61h6pc3k7fij2q7kh1fpg3sapn4lika-imagemagick-6.9.12-1-dev/bin/Wand-config'
substituteStream(): WARNING: pattern '/nix/store/vlggxvpr2zfv54q89fs429nqrhzlngb4-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/h61h6pc3k7fij2q7kh1fpg3sapn4lika-imagemagick-6.9.12-1-dev/bin/Wand-config'
```
Please check the offending substituteInPlace for typos or changes in source.

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/graphics/ImageMagick/default.nix:79:3:
```
   |
79 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
