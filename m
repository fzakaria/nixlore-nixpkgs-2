From: "senges" <senges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pip broken with strict version check
Date: Wed, 02 Nov 2022 23:08:07 +0000
Message-ID: <198059.c1301476303@nixpkgs.nixlore.dev>
In-Reply-To: <198059@nixpkgs.nixlore.dev>
References: <198059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198059#issuecomment-1301476303
X-GitHub-Login: senges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @mweinelt I've just seen you were the last person to provide `python310Packages.pip` version update :wave: 

> TLDR; actual version of pip `22.2.2` is broken on Nix due to a preliminary version check. pip is looking for its executable in the wrong directory. New pip version `23.0` is fixing the bug.

It's a quite annoying issue, and I suppose I'm not the only person using pip in the Nix world.
I was considering opening a simple PR in`nixos-unstable` branch to update `version` and `sha256` in [python pip module definition](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/python-modules/pip/default.nix).

But I'm still quite new to the Nix world and I'm not sure how this situation should be handled. I'm far from having the technical abilities to do extensive testings and make sure this new version isn't breaking anything or introducing new bugs.

Deeply sorry for the unsolicited ping, but as pip is a quite important piece of software I thought I might bring this bug to your attention :pray:
