From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Instructions for contributing to nixpkgs docs do not work
Date: Sat, 29 May 2021 09:54:34 +0000
Message-ID: <124743.c850806495@nixpkgs.nixlore.dev>
In-Reply-To: <124743@nixpkgs.nixlore.dev>
References: <124743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124743#issuecomment-850806495
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-shell has a specific setup to allow running stdenv phases such as
```
[nix-shell]$ buildPhase
```
https://nixos.org/manual/nix/unstable/command-ref/nix-shell.html
