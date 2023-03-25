From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib/customisation: callPackageWith should abort with errors
Date: Sat, 25 Mar 2023 16:10:39 +0000
Message-ID: <222963.r1357859867@nixpkgs.nixlore.dev>
In-Reply-To: <222963@nixpkgs.nixlore.dev>
References: <222963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222963#pullrequestreview-1357859867
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

https://nixos.org/manual/nix/stable/language/builtins.html?highlight=throw#builtins-throw
> Throw an error message s. This usually aborts Nix expression evaluation, but in nix-env -qa and other commands that try to evaluate a set of derivations to get information about those derivations, a derivation that throws an error is silently skipped (which is not the case for abort).

lib change lgtm, the error message is okay

Reviewed-by: Artturin <Artturin@users.noreply.github.com>
