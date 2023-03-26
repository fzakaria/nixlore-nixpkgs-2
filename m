From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/woodpecker: refactor to multi-agents setup
Date: Sun, 26 Mar 2023 11:04:57 +0000
Message-ID: <221877.c1484062405@nixpkgs.nixlore.dev>
In-Reply-To: <221877@nixpkgs.nixlore.dev>
References: <221877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221877#issuecomment-1484062405
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll need to revisit this since I still experience my issue with DNS resolution with this module. I had mistakenly added `services.unbound.resolveLocalQueries = false` and forgotten about it. This was hiding the fact that the `BindReadOnlyPath` option did not in fact solve my issue.
