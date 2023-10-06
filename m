From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: add per-user groups by default
Date: Fri, 06 Oct 2023 18:17:05 +0000
Message-ID: <199705.c1751215962@nixpkgs.nixlore.dev>
In-Reply-To: <199705@nixpkgs.nixlore.dev>
References: <199705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199705#issuecomment-1751215962
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the special Linux VM runner for macOS, it virtualizes a NixOS
system for macOS, this means that the VM configuration is tripping your
code somehow.

Le ven. 6 oct. 2023 à 20:15, Bjørn Forsman ***@***.***> a
écrit :

> ofborg detected this issue:
>
> error: The macOS linux builder should not need a stateVersion to be set,
> but a module
> has accessed stateVersion nonetheless.
> Please inspect the trace of the following command to figure out which
> module
> has a dependency on stateVersion.
>
> nix-instantiate --attr darwin.linux-builder --show-trace
>
> Why are NixOS module files referenced by macOS? Do I have to add
> !stdenv.isDarwin predicates all over?
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/199705#issuecomment-1751213775>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AACMZRDLALDFWWFUJXJKD5LX6BDDZAVCNFSM6AAAAAARX6W3OKVHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMYTONJRGIYTGNZXGU>
> .
> You are receiving this because you were assigned.Message ID:
> ***@***.***>
>
