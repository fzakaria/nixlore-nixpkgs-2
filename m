From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nsd: atomically create state directories with appropriate mode
Date: Sat, 01 May 2021 23:49:53 +0000
Message-ID: <121427.r649826900@nixpkgs.nixlore.dev>
In-Reply-To: <121427@nixpkgs.nixlore.dev>
References: <121427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121427#pullrequestreview-649826900
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have merge rights, but I do have a query. I thought about suggesting `(umask 377 && ...)` instead of `mktemp`/`install`, but since you need to set owner and group I like your way better.
