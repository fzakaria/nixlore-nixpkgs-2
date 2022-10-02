From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] check-meta.nix, lib/types.nix: type check changes, more documentation
Date: Sun, 02 Oct 2022 12:25:47 +0000
Message-ID: <191171.c1264631468@nixpkgs.nixlore.dev>
In-Reply-To: <191171@nixpkgs.nixlore.dev>
References: <191171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191171#issuecomment-1264631468
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to point out that the reason why we are in this situation in the first place is that `meta` was an untyped mess without any checks for so long. Enabling security guards after the fact will never result in a smooth transition.

Going back and reverting this change is not an option. Instead, I'd like to have a constructive discussion about [ways to bring this forward](https://github.com/NixOS/nixpkgs/pull/191171#issuecomment-1260692375). I personally have no use cases that involve custom meta attributes, therefore I have no particular preferences for one above the other.
