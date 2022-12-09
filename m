From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Expressions using `builtins.fromTOML` + `builtins.readFile` can't be evaluated on the installer image.
Date: Fri, 09 Dec 2022 20:09:28 +0000
Message-ID: <175125.c1344737438@nixpkgs.nixlore.dev>
In-Reply-To: <175125@nixpkgs.nixlore.dev>
References: <175125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175125#issuecomment-1344737438
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 2. (Apparently) running the `os-prober` NixOS test also suffices

That test also runs fine for me (even on https://github.com/NixOS/nixpkgs/pull/182980 's base), and has been running fine on Hydra.

> This also happens with `builtins.fromJSON` -- after applying the above patch to fix the TOML issue, I can't install from an ISO built on `master` because of `matrix-appservice-irc`.

Could you clarify this? What call to `builtins.fromJSON` were you referring to? Do I need to enable `matrix-appservice-irc` to reproduce this?
