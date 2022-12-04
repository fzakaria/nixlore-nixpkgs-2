From: "tv42" <tv42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `gitignoreSource` fails with `nix/master` with flakes due to "The path ~/.gitconfig can not be resolved in pure mode"
Date: Sun, 04 Dec 2022 00:20:04 +0000
Message-ID: <179172.c1336285487@nixpkgs.nixlore.dev>
In-Reply-To: <179172@nixpkgs.nixlore.dev>
References: <179172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179172#issuecomment-1336285487
X-GitHub-Login: tv42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that `nix flake lock --update-input gitignore`, bringing in <https://github.com/hercules-ci/gitignore.nix/pull/58>, fixed this for me.
