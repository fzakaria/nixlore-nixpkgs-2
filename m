From: "GuillaumeDesforges" <GuillaumeDesforges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unable to install jdk in nixos/nix docker, selector 'jdk*' matches not derivations
Date: Fri, 27 Aug 2021 10:04:35 +0000
Message-ID: <133786.c907085601@nixpkgs.nixlore.dev>
In-Reply-To: <133786@nixpkgs.nixlore.dev>
References: <133786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133786#issuecomment-907085601
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can also use `nix-env --install openjdk`.

* `--install` is short for `-i` previously used/suggested
* `openjdk` is an alias for the "latest" jdk

https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix#L11716

So I don't think this would solve the core issue.
