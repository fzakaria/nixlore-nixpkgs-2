From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixStatic: set derivation name to "nix-static-${version}"
Date: Tue, 13 Apr 2021 10:11:18 +0000
Message-ID: <119310.c818620102@nixpkgs.nixlore.dev>
In-Reply-To: <119310@nixpkgs.nixlore.dev>
References: <119310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119310#issuecomment-818620102
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since `overrideDerivation` is evil, maybe this could be fixed at the source, namely in the `nix` derivation? I.e. do

The best we can do with `overrideAttrs` is `nix-static-2.3.10-x86_64-unknown-linux-musl`. This should be enough as well, right?
