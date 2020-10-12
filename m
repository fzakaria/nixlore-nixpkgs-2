From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smos: init at 0.1.0
Date: Mon, 12 Oct 2020 10:22:18 +0000
Message-ID: <99713.c707031302@nixpkgs.nixlore.dev>
In-Reply-To: <99713@nixpkgs.nixlore.dev>
References: <99713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99713#issuecomment-707031302
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should I import the nix file in the smos repo instead?

You can't do that since Hydra doesn't allow import from derivation, we will be able to do that with flakes.

> There is a module at https://github.com/NorfairKing/smos/blob/development/nix/module.nix, can I somehow add it to nixpkgs without moving it out of the smos repo?

Same answer as above :)
