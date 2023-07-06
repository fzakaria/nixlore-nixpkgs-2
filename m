From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] milkytracker: adopt, 1.03.00 -> 1.04.00
Date: Thu, 06 Jul 2023 14:28:08 +0000
Message-ID: <241669.c1623783414@nixpkgs.nixlore.dev>
In-Reply-To: <241669@nixpkgs.nixlore.dev>
References: <241669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241669#issuecomment-1623783414
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> what would a terminal-snippet in milkytracker's README.md look like to setup a dev-environment for milkytracker devs which already have nix installed

`nix-shell '<nixpkgs>' -A milkytracker` will drop you into a shell with all inputs for the `milkytracker` derivation from your `nixpkgs` channel.

For maintenance on your end though, it might make sense to instead have a version of the `default.nix` in your repo. Or a `shell.nix` for more granular control over the shell. Or a `flake.nix` for the fancy new way of doing all of these things.

I'd recommend you join one of the [Nix/Nixpkgs/NixOS communities](https://nixos.org/community/), this might not be the best place to ask these questions.
