From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pwntools: Allow to use any debugger
Date: Tue, 25 Aug 2020 23:18:01 +0000
Message-ID: <95870.c680315491@nixpkgs.nixlore.dev>
In-Reply-To: <95870@nixpkgs.nixlore.dev>
References: <95870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95870#issuecomment-680315491
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the `toPythonApplication` allows for the commands to be used without exposing the underlying python package set. see https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonapplication-function and https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#topythonapplication-function.

but this should allow users to do `nix-shell -p pwntools --run "pwn -h"`
