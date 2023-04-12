From: "Magellol" <Magellol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shell_gpt: 0.7.3 -> 0.8.8
Date: Wed, 12 Apr 2023 17:27:03 +0000
Message-ID: <225840.c1505657736@nixpkgs.nixlore.dev>
In-Reply-To: <225840@nixpkgs.nixlore.dev>
References: <225840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225840#issuecomment-1505657736
X-GitHub-Login: Magellol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MGlolenstine no luck. same error message. I'm confused 😛 

```
→ nix-build -A shell_gpt -I nixpkgs=.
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
