From: "GuillaumeDesforges" <GuillaumeDesforges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unable to install jdk in nixos/nix docker, selector 'jdk*' matches not derivations
Date: Sat, 28 Aug 2021 11:07:51 +0000
Message-ID: <133786.c907610925@nixpkgs.nixlore.dev>
In-Reply-To: <133786@nixpkgs.nixlore.dev>
References: <133786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133786#issuecomment-907610925
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On a note: I had not seen you were not on NixOS. Maybe just `nix-env -iA nixpkgs.jdk8` would do the trick

Btw if you are using dockerfile you can probably copy a Nix file with the proper package (or nix flake) and install from it, it'll relieve you of over complicated code in Dockerfile. Though this is an opinionated choice.
