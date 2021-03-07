From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Drop Google Play Music-related packages
Date: Sun, 07 Mar 2021 12:59:45 +0000
Message-ID: <115239.c792275269@nixpkgs.nixlore.dev>
In-Reply-To: <115239@nixpkgs.nixlore.dev>
References: <115239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115239#issuecomment-792275269
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > we need aliases for all programs removed.
> 
> Are you sure? I think anyone using them will know by now that the service was discontinued.

Still, these packages might get evaluated somewhere but not used.

> > > For some reason, this breaks `beetsExternalPlugins.check`.
> >
> > It is already failing on master.
> 
> Oops, I meant `beetsExternalPlugins.alternatives`.

Just checked, and `alternatives` doesn't fail on master but `check` does. An update to alternatives might help:

https://github.com/geigerzaehler/beets-alternatives/releases

And although it's not directly related to this PR, marking `beetsExternalPlugins.check` as broken would be nice.
