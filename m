From: "gunar" <gunar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-copilot-cli: init at version 0.1.21
Date: Mon, 13 Mar 2023 23:54:33 +0000
Message-ID: <221090.c1467133478@nixpkgs.nixlore.dev>
In-Reply-To: <221090@nixpkgs.nixlore.dev>
References: <221090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221090#issuecomment-1467133478
X-GitHub-Login: gunar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[The instructions](doc/languages-frameworks/javascript.section.md) tell me that, after calling `generate.sh`, I should execute `nix-build -A nodePackages.<new-or-updated-package>` but that's not working. I'm getting this error:
```
error: cannot evaluate a function that has an argument without a value ('pkgs')

       Nix attempted to evaluate a function as a top level expression; in
       this case it must have its arguments supplied either by default
       values, or passed explicitly with '--arg' or '--argstr'. See
       https://nixos.org/manual/nix/stable/expressions/language-constructs.html#functions.

       at /home/g/code/nixpkgs/pkgs/development/node-packages/default.nix:1:3:

            1| { pkgs, lib, nodejs, stdenv}:
             |   ^
            2|
```
