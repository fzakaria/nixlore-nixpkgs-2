From: "MichaelAkvo" <MichaelAkvo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Every NixOS module should have a section in the manual
Date: Wed, 11 Jan 2023 14:30:19 +0000
Message-ID: <193297.c1378838702@nixpkgs.nixlore.dev>
In-Reply-To: <193297@nixpkgs.nixlore.dev>
References: <193297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193297#issuecomment-1378838702
X-GitHub-Login: MichaelAkvo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just stumbled upon this issue when trying to find a way to install components for google cloud sdk. The [solution] is not documented and I was lucky to find it in the issue. Not only modules but functions should also generate documentation. Python has doc-strings and it seems like there's something like that scattered around the `.nix` files in this repo, but no documentation seems to be generated from this.

Rust does an amazing job at generating documentation that is easily readable and probably a decade or more before that Java started doing the same with `javadoc`. IMO this should be the ultimate goal of the nixpkgs reference documentation: run a command that parses `.nix` files and generates documentation from them. If possible even allow for the examples in the docs to act as tests, just like in Rust.

[solution]: https://github.com/NixOS/nixpkgs/issues/182856#issuecomment-1239627272
