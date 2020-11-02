From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: mutually exclusive services; application to acme
Date: Mon, 02 Nov 2020 16:34:00 +0000
Message-ID: <102387.c720582330@nixpkgs.nixlore.dev>
In-Reply-To: <102387@nixpkgs.nixlore.dev>
References: <102387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102387#issuecomment-720582330
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to me to overlap somewhat with the `Conflicts=` relationship? It certainly feels awkward… :/

I think having the services in question acquire (and wait for) a write lock on a common file would be a more elegant approach.
