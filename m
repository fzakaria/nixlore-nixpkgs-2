From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireguard: add options to punch-through non-symmetric NATs
Date: Wed, 30 Jun 2021 22:25:05 +0000
Message-ID: <128014.c871766596@nixpkgs.nixlore.dev>
In-Reply-To: <128014@nixpkgs.nixlore.dev>
References: <128014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128014#issuecomment-871766596
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think I really like the idea of logic like this, which is applicable outside the context of NixOS and even nixpkgs, living within nixpkgs. IMHO this deserves its own repository and a package, for better reusability e.g. on other distributions, rather than being inlined into the NixOS wireguard module.

What it does is pretty cool though :)
