From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perlPackages.HTTPTinyCache: init at 0.002
Date: Wed, 09 Dec 2020 07:07:55 +0000
Message-ID: <106291.c741580464@nixpkgs.nixlore.dev>
In-Reply-To: <106291@nixpkgs.nixlore.dev>
References: <106291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106291#issuecomment-741580464
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 Thanks for the reviews! 

However, I'd like to avoid adding  `${version}` to `url`: It means making automatic updating having to handle variable interpolation, or more likely adding hacky special cases to parsing, something which I'd like to avoid if possible. (It's also a pattern only used by only 10 derivations i `perl-packages.nix`)

PS: I've started working on a new update script after volth left and the cpan2nix tool disappeared  [nix-update-perl-packages](https://github.com/stigtsp/nix-update-perl-packages). It's still in early phase, but thinking to model after `update-python-libraries.py`. Contributions welcome.
