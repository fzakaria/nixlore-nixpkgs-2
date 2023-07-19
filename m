From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/boot/stage-1: chase symlinks when copying binaries
Date: Wed, 19 Jul 2023 22:45:16 +0000
Message-ID: <244177.c1642861433@nixpkgs.nixlore.dev>
In-Reply-To: <244177@nixpkgs.nixlore.dev>
References: <244177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244177#issuecomment-1642861433
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> after 2 attempts which failed in the past, it got tabled for the time being...

Switching to flakes with ``--impure`` is very easy. You just add the input, the nixosSystem boilerplate and load the old configuration.nix in modules.

> Did this really get merged into master while still failing some tests?

ofborg didn't run them but hydra will and the channel/branch won't advance if they fail.
