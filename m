From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] make-initrd-ng: use goblin instead of shelling out to patchelf and friends
Date: Sun, 31 Jul 2022 12:58:59 +0000
Message-ID: <183941.c1200420351@nixpkgs.nixlore.dev>
In-Reply-To: <183941@nixpkgs.nixlore.dev>
References: <183941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183941#issuecomment-1200420351
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to reiterate my arguments in favor of this on Matrix:

- `goblin` isn't some random crate, it's actively maintained and used by a whole lot of people, including Sentry, Maturin, a bunch of crypto projects and many others
- The deps are pure Rust, so we're not really increasing closure size or bootstrap complexity by a relevant amount
- Keeping the deps up to date will be much easier when make-initrd-ng grows out of nixpkgs and into its own repo, which I'm expecting to happen sooner rather than later
