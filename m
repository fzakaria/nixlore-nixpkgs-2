From: "leungbk" <leungbk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsWithPackagesFromUsePackage fails at build time
Date: Wed, 14 Jun 2023 03:16:13 +0000
Message-ID: <237559.c1590390680@nixpkgs.nixlore.dev>
In-Reply-To: <237559@nixpkgs.nixlore.dev>
References: <237559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237559#issuecomment-1590390680
X-GitHub-Login: leungbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> error: anonymous function at /nix/store/ca2dnwrp8hya3j29hk0m9c7prwpg7fl9-nixos-22.11/nixos/pkgs/top-level/emacs-packages.nix:58:53 called with unexpected argument 'elpaDevelPackages'

`22.11` is deprecated, so newer versions of the `emacs-overlay` will not work. You should either update to `23.05` or stick to an older revision of the overlay.

BTW `emacsWithPackagesFromUsePackage` is specific to the overlay, and does not exist in upstream nixpkgs.
