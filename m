From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reorganize NixOS profile modules ("archetypes"?)
Date: Mon, 05 Sep 2022 15:53:42 +0000
Message-ID: <189840.c1237242026@nixpkgs.nixlore.dev>
In-Reply-To: <189840@nixpkgs.nixlore.dev>
References: <189840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189840#issuecomment-1237242026
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> archetype

Nix already comes with a fair share of obscure terms (derivation, instantiation, attribute set, channel), but NixOS has somehow managed to keep that down: there's basically just options, modules and types (let's ignore `NIXOS_LUSTRATE` for a moment here ;). 

I'm sure this is subjective, but "archetype" (while being perfectly accurate, with access to a dictionary) feels really obscure. If the Nix/NixOS profile clash is a problem (personally I've never even realised this), I'd suggest to think of something more common. Maybe preset or template.
