From: "4z3" <4z3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nftables: add redirect for /etc/hosts to checkRuleset
Date: Thu, 06 Jul 2023 17:42:56 +0000
Message-ID: <241680.c1624081341@nixpkgs.nixlore.dev>
In-Reply-To: <241680@nixpkgs.nixlore.dev>
References: <241680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241680#issuecomment-1624081341
X-GitHub-Login: 4z3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What do you think?

I don't think it's overkill, and I'm fine with either solution. I wasn't aware / didn't bother checking whether there was already something related. I just needed a way to allow my configuration to build.

That said, in https://github.com/NixOS/nixpkgs/pull/238846 at least /etc/services should redirect to `environment.etc.services.source` because that can also be overridden as e.g. done [here](https://cgit.krebsco.de/stockholm/tree/krebs/3modules/iana-etc.nix). And for consistency, /etc/protocols should probably also point to `environment.etc.protocols.source`.
