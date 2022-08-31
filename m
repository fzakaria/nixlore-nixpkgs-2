From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-generate-config: generate flake.nix alongside configuration.nix
Date: Wed, 31 Aug 2022 11:27:23 +0000
Message-ID: <189048.c1232812129@nixpkgs.nixlore.dev>
In-Reply-To: <189048@nixpkgs.nixlore.dev>
References: <189048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189048#issuecomment-1232812129
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adisbladis 

> I think this should be guarded behind a CLI parameter and be opt-in as flakes are not stable.

I disagree. We are stabilizing flakes, this is part of it. This PR can be merged when flakes are stable, I don't mind in which order this occurs. I originally implemented `--no-write-flake` and defaulted it to true. But then I realized that this would just make everything messier, and introduce unnecessary complexity to the script. We have to remember that flakes **will be** stable, instead of creating tons of unnecessary distinctions in code to separate flakes.
