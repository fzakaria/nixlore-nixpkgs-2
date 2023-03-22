From: "uosis" <uosis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hidpi: remove
Date: Wed, 22 Mar 2023 03:10:41 +0000
Message-ID: <222236.c1478861348@nixpkgs.nixlore.dev>
In-Reply-To: <222236@nixpkgs.nixlore.dev>
References: <222236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222236#issuecomment-1478861348
X-GitHub-Login: uosis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It would be nice if we could emit a warning for anyone who has the old option set. Not only is it deprecated, but its behavior has also changed (in previous PR).
> > I did a casual upgrade, rebooted into ugly fonts, and ended up having to chase this.
> 
> Could you send a PR to enable this?

I looked into adding the warning, and according to [here](https://github.com/NixOS/nixpkgs/blob/master/lib/modules.nix#L1029), `mkRenamedOptionModule` is already supposed to emit a warning.

I was not getting one for some reason, but that's probably not in scope for this change.
