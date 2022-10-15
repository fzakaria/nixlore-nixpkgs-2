From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Examples in NixOS options manual do not escape attribute names
Date: Sat, 15 Oct 2022 22:07:37 +0000
Message-ID: <195562.c1279840793@nixpkgs.nixlore.dev>
In-Reply-To: <195562@nixpkgs.nixlore.dev>
References: <195562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195562#issuecomment-1279840793
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not really in favour of introducing a new ad-hoc format ("JSON with possibly Nix-escaped keys") for something publicly exported like `options.json`. For a similar reason, I am not in favour of pushing `literalExpression` down into regular values (creating another ad-hoc format). I think "regular value or top-level `_type`" is ad-hoc enough. I am also not sure that flexibility in renderers is a goal worth pursuing; maybe some uniformity would be nice, along with avoiding duplicated work. Minimising Nix processing is a valid concern though.

cc @roberth
