From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] haskellPackages: update stackage and hackage
Date: Thu, 27 Oct 2022 15:54:07 +0000
Message-ID: <196169.c1293741504@nixpkgs.nixlore.dev>
In-Reply-To: <196169@nixpkgs.nixlore.dev>
References: <196169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196169#issuecomment-1293741504
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm tentatively attributing the `rel8` failure to rosetta or the weirdness with darwin builders atm – we'll just see.

Edit: Indeed *something* weird is going on. The derivation [build fine on ofborg](https://logs.nix.ci/?attempt_id=f726499f-1ea6-4609-bb1b-de4029ed03f8&key=nixos%2Fnixpkgs.196169) which also relies on rosetta.
