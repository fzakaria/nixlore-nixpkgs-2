From: "Atry" <Atry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.generators: add toTOML
Date: Wed, 10 Apr 2024 18:53:21 +0000
Message-ID: <243390.c2048228569@nixpkgs.nixlore.dev>
In-Reply-To: <243390@nixpkgs.nixlore.dev>
References: <243390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243390#issuecomment-2048228569
X-GitHub-Login: Atry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Still, it might be good to give users at least the option to pick between eval-time and build-time generation for use-cases like these. I think this should then be integrated into `pkgs.formats` though, e.g. such that there's a standard flag like `pkgs.formats.toml { evalTimeGenerator = true; }`, instead of having to use `lib.generators` directly.

@infinisil  Could you elaborate why you think `pkgs.formats.toml { evalTimeGenerator = true; }` would be better than `lib.generators.toTOML`? 

I think it would be nice to have a single API for both eval-time and build-time generation if we haven't have `lib.generators`. But given that we already have both `lib.generators` and `pkgs.formats`, it would be easier to just keep both.
