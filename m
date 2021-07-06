From: "dlesl" <dlesl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elvis-erlang: init at 1.0.1
Date: Tue, 06 Jul 2021 18:00:52 +0000
Message-ID: <129347.c874969248@nixpkgs.nixlore.dev>
In-Reply-To: <129347@nixpkgs.nixlore.dev>
References: <129347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129347#issuecomment-874969248
X-GitHub-Login: dlesl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @dlesl thank you for your contribution! heart
> It looks good to me.
> Minor point, the repo says that the escript is self contained, but `nix path-info -rS ./results/elvis-erlang` will show that the nix closure has a dependency on erlang. I checked the directory and it doesn't include erts, so I guess it's not `self-contained` but requires erlang actually. Not a big deal at all.

Thanks, yea it's a bit misleading but `escript`s will always have a dependency on `erlang`, I guess it means "self-contained except for OTP" :D 

> It's great that this adds another example of rebar3 built package!

Yea! I think it's important to actually use this tooling in `nixpkgs` to keep it from bitrotting
