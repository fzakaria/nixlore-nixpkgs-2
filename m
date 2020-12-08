From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firewall started before all users created
Date: Tue, 08 Dec 2020 15:42:15 +0000
Message-ID: <106127.c740698316@nixpkgs.nixlore.dev>
In-Reply-To: <106127@nixpkgs.nixlore.dev>
References: <106127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106127#issuecomment-740698316
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tg-x wrote:
> i looked at the commit logs of firewall.nix and put a few committers from there who committed things related to the ordering of the firewall service.

Ah, okay, that explains it, thanks.

> perhaps would be useful to add explicit maintainer information to modules too?

This is [already](https://github.com/NixOS/nixpkgs/blob/e4a7c4268b2f6a4382bdd5e17265c7df145139f0/nixos/modules/misc/meta.nix) [possible](https://github.com/NixOS/nixpkgs/blob/e4a7c4268b2f6a4382bdd5e17265c7df145139f0/nixos/modules/profiles/hardened.nix#L9-L11).
