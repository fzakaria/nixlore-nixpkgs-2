From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pyopenssl fails to build on aarch64-darwin
Date: Thu, 30 Jun 2022 19:43:59 +0000
Message-ID: <175875.c1171609419@nixpkgs.nixlore.dev>
In-Reply-To: <175875@nixpkgs.nixlore.dev>
References: <175875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175875#issuecomment-1171609419
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure how it would be done, but it would be nice if there was some standard workaround for this since so many packages have `pyopenssl` as a dependency, including things like Kitty which is one of the most popular terminal emulators. I've implemented a manual workaround in my own config, but it would be nice if folks less familiar with Nix don't end up updating their channels and running into issues with important packages like Kitty.
