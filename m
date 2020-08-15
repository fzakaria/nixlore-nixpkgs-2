From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rename incorrectly named vim Dracula plugin
Date: Sat, 15 Aug 2020 20:31:53 +0000
Message-ID: <95371.c674444390@nixpkgs.nixlore.dev>
In-Reply-To: <95371@nixpkgs.nixlore.dev>
References: <95371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95371#issuecomment-674444390
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we could change vim-plugin-names format to be able to specify the nix attribute name. This is how I addressed it for the lua ecosystem (see https://github.com/NixOS/nixpkgs/blob/master/maintainers/scripts/luarocks-packages.csv , haskell has a similar .yaml configuration).
It may sound overkill but I believe we will eventually get there to specify a maintainer or pin a version when the need arises (some plugins are more complex than others, aka coc.nvim/unicode.vim etc).

At some point, we might want to standardize such a configuration file across the different "language packages to nix derivation" ecosystems.
