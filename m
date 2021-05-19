From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: configuration-common.nix -> overrides.nix
Date: Wed, 19 May 2021 09:49:37 +0000
Message-ID: <123647.c843939100@nixpkgs.nixlore.dev>
In-Reply-To: <123647@nixpkgs.nixlore.dev>
References: <123647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123647#issuecomment-843939100
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

interesting feedback, do results outside configuration-common matter that much ? (I guess you are interested in configuration-hackage2nix). You could filter hackage-packages.nix out or we could move the file so it isn't taken into account into the grep.
"configuration-overrides.nix" would work too but I find the "configuration" prefix meaningless. These files are not really `config` as I see it (else the whole nixpkgs is),  except maybe for the yaml files.

For more context, maybe it's not something to be tackled on at the haskell level but at the nixpkgs level but when I started out nix I felt like everytime I had to work with the new language in nix I had to start from scratch (I starterd out with the python set and the haskell one works very differently). Maybe the haskell convention should be adopted by others instead of what I am doing here but I liked the "overrides.nix" / "generated.nix" approach better.
