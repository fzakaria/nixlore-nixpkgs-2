From: "InLaw" <InLaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python3x vs Python3xFull # interpreter does not know about replaced/stripped pacakges of minimal python called pkgs.python38
Date: Wed, 13 Jan 2021 07:21:20 +0000
Message-ID: <108840.c759258286@nixpkgs.nixlore.dev>
In-Reply-To: <108840@nixpkgs.nixlore.dev>
References: <108840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108840#issuecomment-759258286
X-GitHub-Login: InLaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Pypi isn't really used to compose python environments

Perhaps we live in parallel universes 
- I [haven't seen](https://discourse.nixos.org/t/mixed-python-c-with-python-runtime-dependencies/7679) any real project that does not need to get additional [packages](https://discourse.nixos.org/t/unable-to-get-development-shell-with-for-a-local-python-package/10877/2) from pypi repo/or github (that is one reason why mach-nix exists)
-- pypi or github or conda-forge .. any repo release packages by default only compiled/compatible with the original (sized) python interpreter

the contrary is the case
- there are a hand full of nixpkgs which are used (e.g. python3x, tensorflow, [py]torch,..) [all other packages](https://discourse.nixos.org/t/unable-to-get-development-shell-with-for-a-local-python-package/10877/2) get imported via non-nixpkgs repos
