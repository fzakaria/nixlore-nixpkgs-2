From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: don't start intro with nix-env (and a framework for (re)ordering the Nixpkgs manual?)
Date: Fri, 22 Sep 2023 11:14:22 +0000
Message-ID: <255137.c1731243091@nixpkgs.nixlore.dev>
In-Reply-To: <255137@nixpkgs.nixlore.dev>
References: <255137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255137#issuecomment-1731243091
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Draft text for introduction how you would even use Nixpkgs before we can consider configuring it (ie prerequisite to Global configuration chapter)
```

Nixpkgs can be used in many ways, through various configuration management tools, and through Nix commands such as `nix-build`. Each of these tools may have their own conventions, drawbacks and benefits.

Most tools are configured declaratively, using files:

- `nix-build`: a simple tool that does not add packages the anything, except the local store and a `./result` symlink.
- [NixOS](https://nixos.org): an operating system where you can install Nixpkgs packages using [`environment.systemPackages`](https://search.nixos.org/options?show=environment.systemPackages&query=environment.systemPackages)
- [home-manager](FIXME): a configuration manager for the user environment

Nix also offers imperative package management, where it's possible to add packages one at a time, but is harder to reproduce:

- [`nix-env`](https://nixos.org/manual/nix/stable/command-ref/nix-env): imperative tool that manages profile



<!-- TODO

- where to put it, what's the syntax?

- which options are out there?
   - examples of problems

- TODO: move more info into the option docs

-->

```
