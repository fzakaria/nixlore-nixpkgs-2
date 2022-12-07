From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installer doesn't update nixpkgs flake input correctly
Date: Wed, 07 Dec 2022 21:27:52 +0000
Message-ID: <204292.c1341619532@nixpkgs.nixlore.dev>
In-Reply-To: <204292@nixpkgs.nixlore.dev>
References: <204292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204292#issuecomment-1341619532
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I agree that the use of `nix shell nixpkgs#hello` should be kept possible, but it should be carefully treated so that users get packages from the exact commit their system is on, a possible choice would be setting `nix.registry.nixpkgs.flake = inputs.nixpkgs` in the generated NixOS configuration.

Then it would work different between nixos and none nixos systems which is also not great.

> And the flake inputs should be explicitly specified in the template, not implicitly from a flake registry fetched from a github url shared by the entire world.

One improvement I would do.
