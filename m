From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluxcd: 0.38.3 -> 0.39.0
Date: Mon, 13 Feb 2023 21:41:14 +0000
Message-ID: <214203.c1428727753@nixpkgs.nixlore.dev>
In-Reply-To: <214203@nixpkgs.nixlore.dev>
References: <214203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214203#issuecomment-1428727753
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @superherointj could this be backported to release-22.11 by adding the `backport: release-22.11` tag?

You can always add it and see how it goes.

I personally only use unstable. (Nix has rollback in any issue.) IMO everyone should use it from unstable because using older versions is usually not desirable. Imagine, creating a cluster just to have to migrate it soon(er). I don't like that.

Nix allows you to use this application from unstable, despite your system being in stable. (Just add a new input to your flake and reference application from there.) (Which solves your issue. + You get every new upgrade free.)

I can barely keep up working from unstable, doing double work is too much for me. I don't like/use stable at all.

> I'd rather spend time moving forward than backwards. - superherointj
