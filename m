From: "Magellol" <Magellol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shell_gpt: 0.7.3 -> 0.8.8
Date: Wed, 12 Apr 2023 13:02:01 +0000
Message-ID: <225840.c1505237599@nixpkgs.nixlore.dev>
In-Reply-To: <225840@nixpkgs.nixlore.dev>
References: <225840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225840#issuecomment-1505237599
X-GitHub-Login: Magellol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to test this but I'm not sure what is the process. 

I've forked this repo and I'm trying to follow this section https://nixos.org/manual/nixpkgs/stable/#chap-submitting-changes:~:text=Test%20your%20changes.%20If%20you%20work%20with

```console
$ git clone ...
$ cd nixpkgs/pkgs/tools/misc/shell_gpt/default.nix
$ nix-build -A shell_gpt .
```

But I get the following error
```
→ nix-build -A shell_gpt .
error: cannot evaluate a function that has an argument without a value ('lib')

       Nix attempted to evaluate a function as a top level expression; in
       this case it must have its arguments supplied either by default
       values, or passed explicitly with '--arg' or '--argstr'. See
       https://nixos.org/manual/nix/stable/#ss-functions.

       at /Work/nixpkgs/pkgs/tools/misc/shell_gpt/default.nix:1:3:

            1| { lib
             |   ^
            2| , python3
```
I'm sure there is something I'm missing. Note I'm not running `nixos`.
