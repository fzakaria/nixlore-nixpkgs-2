From: "GuillaumeDesforges" <GuillaumeDesforges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unable to install jdk in nixos/nix docker, selector 'jdk*' matches not derivations
Date: Wed, 18 Aug 2021 08:14:13 +0000
Message-ID: <133786.c900914070@nixpkgs.nixlore.dev>
In-Reply-To: <133786@nixpkgs.nixlore.dev>
References: <133786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133786#issuecomment-900914070
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> error: selector 'jdk8' matches no derivations

Means it can't find a package you called `jdk8`.

I'd recommend having a look at https://nixos.org/manual/nix/stable/#ch-basic-package-mgmt

On NixOS:
```
$ nix-env -iA nixos.jdk8
```

on non-NixOS:
```
$ nix-env -iA nixpkgs.jdk8
```

This is not an issue with nixpkgs. You can ask for more help on any Nix beginner channel, such as [Discourse](https://discourse.nixos.org/c/learn/9). 😉
