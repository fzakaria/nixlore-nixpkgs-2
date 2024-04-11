From: "patmuk" <patmuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ```flutter build ios``` fails
Date: Thu, 11 Apr 2024 17:44:37 +0000
Message-ID: <243448.c2050195063@nixpkgs.nixlore.dev>
In-Reply-To: <243448@nixpkgs.nixlore.dev>
References: <243448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243448#issuecomment-2050195063
X-GitHub-Login: patmuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@brokenpylons thanks for your advice! It's a pity that flutter does not play well with nix.

I wanted to do that in a new derivation, but did not succeeded ... how did you do it?
I tried it with `pkgs.stdenv.mkDerivation` only to discover that getting the project's directory is nearly impossible.
It should work in `shellHook` - but that doesn't get called :(

Or did you go the `runCommand` route? I guess here is where __noChroot helps, allowing downloading?

Basically, I would like to
- install flutter in a local subfolder of the project
- have an own nix file, taking care of installing it
- do that only once ...

Many thanks!
